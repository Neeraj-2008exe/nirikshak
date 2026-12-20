// Reads a pack label with Claude or Gemini. Reads only: it never judges
// compliance.
//
// API keys live in Serverpod passwords (`geminiApiKey`, `anthropicApiKey`),
// set with `serverpod cloud password set ...`. They never leave the server.

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:image/image.dart' as img;

const promptVersion = 'extract-v2';

const labelFieldKeys = [
  'brand',
  'generic_name',
  'net_quantity',
  'qty_qualifier',
  'mrp',
  'unit_sale_price',
  'mfg_date',
  'best_before',
  'manufacturer_name_address',
  'importer_name_address',
  'country_of_origin',
  'consumer_care_phone',
  'consumer_care_email',
  'consumer_care_address',
  'gtin',
];

/// One photo sent to the vision model, with optional surface metadata.
class LabelImage {
  final Uint8List bytes;
  final String? surface;
  final String? kind;

  const LabelImage({
    required this.bytes,
    this.surface,
    this.kind,
  });
}

/// Shrinks a photo so its longest side is at most [maxSide] pixels and
/// re-encodes it as JPEG. Returns the input unchanged if it is already small
/// or cannot be decoded. Keeps free-tier vision APIs within token limits.
Uint8List downscaleImage(Uint8List bytes, int maxSide) {
  try {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return bytes;
    if (decoded.width <= maxSide && decoded.height <= maxSide) return bytes;
    final resized = decoded.width >= decoded.height
        ? img.copyResize(decoded, width: maxSide)
        : img.copyResize(decoded, height: maxSide);
    return Uint8List.fromList(img.encodeJpg(resized, quality: 88));
  } on Object {
    return bytes;
  }
}

/// Short provider error text (e.g. "too many images") for 4xx diagnostics.
String _providerMessage(String body) {
  try {
    final d = jsonDecode(body);
    final e = d is Map ? d['error'] : null;
    final m = e is Map ? e['message'] : (d is Map ? d['message'] : null);
    if (m is String && m.isNotEmpty) {
      final t = m.replaceAll(RegExp(r'\s+'), ' ');
      return ': ${t.length > 420 ? t.substring(0, 420) : t}';
    }
  } on Object {
    // not JSON
  }
  return '';
}

(String, Uint8List) _mimeAndBytes(LabelImage image, int? maxSide) {
  final bytes = maxSide == null
      ? image.bytes
      : downscaleImage(image.bytes, maxSide);
  return (detectImageMimeType(bytes), bytes);
}

/// Detects the MIME type of raw image bytes from magic bytes.
/// Falls back to `image/jpeg` when unknown.
String detectImageMimeType(Uint8List bytes) {
  if (bytes.length >= 3 &&
      bytes[0] == 0xFF &&
      bytes[1] == 0xD8 &&
      bytes[2] == 0xFF) {
    return 'image/jpeg';
  }
  if (bytes.length >= 8 &&
      bytes[0] == 0x89 &&
      bytes[1] == 0x50 &&
      bytes[2] == 0x4E &&
      bytes[3] == 0x47 &&
      bytes[4] == 0x0D &&
      bytes[5] == 0x0A &&
      bytes[6] == 0x1A &&
      bytes[7] == 0x0A) {
    return 'image/png';
  }
  if (bytes.length >= 12 &&
      bytes[0] == 0x52 &&
      bytes[1] == 0x49 &&
      bytes[2] == 0x46 &&
      bytes[3] == 0x46 &&
      bytes[8] == 0x57 &&
      bytes[9] == 0x45 &&
      bytes[10] == 0x42 &&
      bytes[11] == 0x50) {
    return 'image/webp';
  }
  return 'image/jpeg';
}

/// Converts a JSON Schema (Claude style) to the OpenAPI subset accepted by
/// Gemini `generationConfig.responseSchema`:
/// - strips `additionalProperties` and `$schema`
/// - converts `type: ["T", "null"]` into `type: "T", nullable: true`
/// - converts nested `properties` and `items` recursively.
Map<String, dynamic> toGeminiResponseSchema(Map<String, dynamic> schema) {
  final out = <String, dynamic>{};
  for (final entry in schema.entries) {
    final key = entry.key;
    final val = entry.value;
    if (key == 'additionalProperties' || key == r'$schema') continue;
    if (key == 'type' && val is List) {
      final nonNull = val.where((e) => e != 'null').toList();
      if (nonNull.isNotEmpty) {
        out['type'] = nonNull.first.toString();
      }
      if (val.contains('null')) {
        out['nullable'] = true;
      }
      continue;
    }
    if (key == 'properties' && val is Map) {
      out['properties'] = {
        for (final p in val.entries)
          p.key.toString(): toGeminiResponseSchema(
            Map<String, dynamic>.from(p.value as Map),
          ),
      };
      continue;
    }
    if (key == 'items' && val is Map) {
      out['items'] = toGeminiResponseSchema(Map<String, dynamic>.from(val));
      continue;
    }
    out[key] = val;
  }
  return out;
}

/// Plain result of one label read; the endpoint maps it to generated models.
class Extraction {
  final List<Map<String, dynamic>> fields;
  final List<Map<String, dynamic>> stickers;
  final bool imageUsable;
  final String? imageIssue;
  final bool packFullyVisible;
  final String categoryGuess;
  final String rawJson;
  final int elapsedMs;

  const Extraction({
    required this.fields,
    required this.stickers,
    required this.imageUsable,
    required this.imageIssue,
    required this.packFullyVisible,
    required this.categoryGuess,
    required this.rawJson,
    required this.elapsedMs,
  });

  /// Parses the model's JSON. Throws [FormatException] on a bad shape.
  factory Extraction.parse(String json, int elapsedMs) {
    final decoded = jsonDecode(json);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Extraction root must be a JSON object');
    }
    final q = decoded['image_quality'];
    if (q is! Map<String, dynamic>) {
      throw const FormatException('Missing image_quality object');
    }
    final rawFields = decoded['fields'];
    final rawStickers = decoded['stickers'];
    if (rawFields is! List || rawStickers is! List) {
      throw const FormatException('fields and stickers must be arrays');
    }
    final issue = ((q['issue'] as String?) ?? '').trim();
    return Extraction(
      fields: [
        for (final item in rawFields)
          if (item is Map) Map<String, dynamic>.from(item),
      ],
      stickers: [
        for (final item in rawStickers)
          if (item is Map) Map<String, dynamic>.from(item),
      ],
      imageUsable: q['usable'] as bool? ?? true,
      imageIssue: issue.isEmpty || issue == 'none' ? null : issue,
      packFullyVisible: decoded['pack_fully_visible'] as bool? ?? false,
      categoryGuess: (decoded['category_guess'] as String?) ?? 'other',
      rawJson: json,
      elapsedMs: elapsedMs,
    );
  }
}

class ExtractionException implements Exception {
  final String message;
  ExtractionException(this.message);
  @override
  String toString() => 'ExtractionException: $message';
}

abstract class LabelExtractor {
  Future<Extraction> extract(Uint8List jpeg);

  /// Extracts a merged field set from one or more photos of the same pack.
  /// Default implementation falls back to [extract] with the first image.
  Future<Extraction> extractMultiple(List<LabelImage> images) {
    if (images.isEmpty) {
      throw ExtractionException('No images provided');
    }
    return extract(images.first.bytes);
  }

  /// Swapped for a fake in tests; the real one in production.
  static LabelExtractor? override;
}

class ClaudeLabelExtractor implements LabelExtractor {
  final String apiKey;
  final Duration timeout;
  ClaudeLabelExtractor(
    this.apiKey, {
    this.timeout = const Duration(seconds: 25),
  });

  static const _model = 'claude-opus-5-5';
  static final _uri = Uri.parse('https://api.anthropic.com/v1/messages');

  static const prompt = '''
You read the label of one packaged product sold in India. Report only what is printed or stuck on the pack. Do not judge whether the pack is legal.

You may receive one or multiple photos of the SAME pack (e.g., front, back, left, right, top, bottom, close-ups). Merge observations across ALL photos into ONE field set.

For every one of the 15 field keys return exactly one entry:
- status "found" with the value as printed, "absent" if the pack visibly lacks it across the provided photos, "unreadable" if glare, blur, folds, cropping, or missing panels hide it.
- confidence 0..1 for how sure you are of the value.
- evidence: the exact text you read, verbatim (empty if none).
- source: printed, sticker, stamped or unknown.
- photo_index: 0-based index of the photo that best shows this field (0 if only one photo).
Keep values literal: "500 g", "₹40.00 (incl. of all taxes)", "MFD 08/2026". Hindi text stays in Hindi.
Report every price sticker: what it covers, its MRP, the MRP underneath, and whether the original is still visible.
image_quality.issue: one short word such as glare, blur, cropped, dark, or "none".
category_guess: food, beverage, personal_care, household, other, or exempt_small (net content 10 g or 10 ml or less).''';

  static Map<String, dynamic> get schema => {
    'type': 'object',
    'additionalProperties': false,
    'required': [
      'fields',
      'stickers',
      'image_quality',
      'pack_fully_visible',
      'category_guess',
    ],
    'properties': {
      'fields': {
        'type': 'array',
        'items': {
          'type': 'object',
          'additionalProperties': false,
          'required': [
            'key',
            'status',
            'value',
            'confidence',
            'evidence',
            'source',
            'photo_index',
          ],
          'properties': {
            'key': {'type': 'string', 'enum': labelFieldKeys},
            'status': {
              'type': 'string',
              'enum': ['found', 'absent', 'unreadable'],
            },
            'value': {'type': 'string'},
            'confidence': {'type': 'number'},
            'evidence': {'type': 'string'},
            'source': {
              'type': 'string',
              'enum': ['printed', 'sticker', 'stamped', 'unknown'],
            },
            'photo_index': {'type': 'integer'},
          },
        },
      },
      'stickers': {
        'type': 'array',
        'items': {
          'type': 'object',
          'additionalProperties': false,
          'required': [
            'covers_field',
            'sticker_text',
            'sticker_mrp',
            'underlying_mrp',
            'original_visible',
          ],
          'properties': {
            'covers_field': {'type': 'string'},
            'sticker_text': {'type': 'string'},
            'sticker_mrp': {'type': 'string'},
            'underlying_mrp': {'type': 'string'},
            'original_visible': {'type': 'boolean'},
          },
        },
      },
      'image_quality': {
        'type': 'object',
        'additionalProperties': false,
        'required': ['usable', 'issue'],
        'properties': {
          'usable': {'type': 'boolean'},
          'issue': {'type': 'string'},
        },
      },
      'pack_fully_visible': {'type': 'boolean'},
      'category_guess': {
        'type': 'string',
        'enum': [
          'food',
          'beverage',
          'personal_care',
          'household',
          'other',
          'exempt_small',
        ],
      },
    },
  };

  @override
  Future<Extraction> extract(Uint8List jpeg) =>
      extractMultiple([LabelImage(bytes: jpeg)]);

  @override
  Future<Extraction> extractMultiple(List<LabelImage> images) async {
    if (images.isEmpty) {
      throw ExtractionException('No images provided');
    }
    // One retry on transient failure (timeout, 429, 5xx).
    for (var attempt = 0; ; attempt++) {
      try {
        return await _once(images);
      } on _Transient catch (e) {
        if (attempt >= 1) throw ExtractionException(e.message);
        await Future<void>.delayed(const Duration(milliseconds: 800));
      }
    }
  }

  Future<Extraction> _once(List<LabelImage> images) async {
    final sw = Stopwatch()..start();
    final content = <Map<String, dynamic>>[
      for (var i = 0; i < images.length; i++) ...[
        {
          'type': 'text',
          'text': _photoLabel(i, images[i]),
        },
        {
          'type': 'image',
          'source': {
            'type': 'base64',
            'media_type': detectImageMimeType(images[i].bytes),
            'data': base64Encode(images[i].bytes),
          },
        },
      ],
      {'type': 'text', 'text': prompt},
    ];

    final body = jsonEncode({
      'model': _model,
      'max_tokens': 4096,
      'output_config': {
        'effort': 'low',
        'format': {'type': 'json_schema', 'schema': schema},
      },
      'fallbacks': 'default',
      'messages': [
        {'role': 'user', 'content': content},
      ],
    });

    final http = HttpClient()..connectionTimeout = timeout;
    try {
      final req = await http.postUrl(_uri).timeout(timeout);
      req.headers
        ..contentType = ContentType.json
        ..set('x-api-key', apiKey)
        ..set('anthropic-version', '2023-06-01')
        ..set('anthropic-beta', 'server-side-fallback-2026-07-01');
      req.add(utf8.encode(body));
      final res = await req.close().timeout(timeout);
      final text = await res.transform(utf8.decoder).join().timeout(timeout);

      if (res.statusCode == 429 || res.statusCode >= 500) {
        throw _Transient('Claude API ${res.statusCode}');
      }
      if (res.statusCode != 200) {
        // Never echo the body: it may quote the request.
        final errType = _extractErrorType(text);
        throw ExtractionException(
          'Claude API ${res.statusCode}${errType == null ? '' : ' ($errType)'}',
        );
      }
      final msg = jsonDecode(text) as Map<String, dynamic>;
      final stop = msg['stop_reason'];
      if (stop == 'refusal') throw ExtractionException('Model declined');
      if (stop == 'max_tokens') throw ExtractionException('Output cut off');
      final block = (msg['content'] as List)
          .cast<Map<String, dynamic>>()
          .firstWhere(
            (b) => b['type'] == 'text',
            orElse: () => throw ExtractionException('No text in response'),
          );
      try {
        return Extraction.parse(
          block['text'] as String,
          sw.elapsedMilliseconds,
        );
      } on FormatException catch (e) {
        throw ExtractionException(
          'Malformed extraction (FormatException: ${e.message})',
        );
      } on Object catch (e) {
        throw ExtractionException('Malformed extraction (${e.runtimeType})');
      }
    } on TimeoutException {
      throw _Transient('Claude API timeout');
    } on SocketException {
      throw _Transient('Network error');
    } finally {
      http.close(force: true);
    }
  }
}

class _Transient implements Exception {
  final String message;
  _Transient(this.message);
}

/// Extracts only sanitized error `status` / `type` and optional `details[].reason`
/// tokens from an API error JSON body without echoing message contents,
/// credentials, or request fragments.
String? _extractErrorType(String body) {
  try {
    final decoded = jsonDecode(body);
    if (decoded is Map) {
      final err = decoded['error'];
      if (err is Map) {
        final safeToken = RegExp(r'^[A-Z0-9_a-z-]+$');
        final status = err['status'] ?? err['type'];
        final statusStr = (status is String && safeToken.hasMatch(status))
            ? status
            : null;
        String? reasonStr;
        final details = err['details'];
        if (details is List) {
          for (final d in details) {
            if (d is Map && d['reason'] is String) {
              final r = d['reason'] as String;
              if (safeToken.hasMatch(r)) {
                reasonStr = r;
                break;
              }
            }
          }
        }
        if (statusStr != null && reasonStr != null) {
          return '$statusStr / $reasonStr';
        }
        return statusStr ?? reasonStr;
      }
    }
  } on Object {
    // Ignore non-JSON error payloads.
  }
  return null;
}

/// Sanitized result of a lightweight Gemini authentication & connectivity check.
class GeminiAuthCheck {
  final bool ok;
  final int statusCode;
  final String? errorType;
  final int elapsedMs;

  const GeminiAuthCheck({
    required this.ok,
    required this.statusCode,
    this.errorType,
    required this.elapsedMs,
  });

  @override
  String toString() => ok
      ? 'OK (HTTP $statusCode, $elapsedMs ms)'
      : 'FAILED (HTTP $statusCode${errorType == null ? '' : ' $errorType'}, $elapsedMs ms)';
}

String _photoLabel(int index, LabelImage image) {
  final s = image.surface;
  final k = image.kind;
  final extra = [
    if (s != null && s.isNotEmpty) 'surface=$s',
    if (k != null && k.isNotEmpty) 'kind=$k',
  ].join(', ');
  return extra.isEmpty ? 'Photo #$index:' : 'Photo #$index ($extra):';
}

/// Reads a pack label with Google Gemini, converting [ClaudeLabelExtractor.schema]
/// to Gemini's OpenAPI-subset `responseSchema`. The key (`geminiApiKey`) stays
/// on the server and is sent only in the `x-goog-api-key` header, never in URLs.
class GeminiLabelExtractor implements LabelExtractor {
  final String apiKey;
  final Duration timeout;
  GeminiLabelExtractor(
    String apiKey, {
    this.timeout = const Duration(seconds: 30),
  }) : apiKey = apiKey.trim();

  static const model = 'gemini-2.5-flash';
  static final _uri = Uri.parse(
    'https://generativelanguage.googleapis.com/v1beta/models/'
    '$model:generateContent',
  );

  /// Exposed for unit testing sanitized HTTP error parsing without network calls.
  static String? sanitizeErrorType(String responseBody) =>
      _extractErrorType(responseBody);

  /// Verifies authentication and connectivity with a minimal text-only request
  /// using the `x-goog-api-key` header (works for both legacy `AIza...` and
  /// newer Google AI Studio `AQ.` Auth keys — no prefix assumptions).
  Future<GeminiAuthCheck> checkConnectivity() async {
    final sw = Stopwatch()..start();
    final body = jsonEncode({
      'contents': [
        {
          'role': 'user',
          'parts': [
            {'text': 'Reply with OK'},
          ],
        },
      ],
      'generationConfig': {'temperature': 0, 'maxOutputTokens': 8},
    });
    final http = HttpClient()..connectionTimeout = timeout;
    try {
      final req = await http.postUrl(_uri).timeout(timeout);
      req.headers
        ..contentType = ContentType.json
        ..set('x-goog-api-key', apiKey);
      req.add(utf8.encode(body));
      final res = await req.close().timeout(timeout);
      final text = await res.transform(utf8.decoder).join().timeout(timeout);
      if (res.statusCode == 200) {
        return GeminiAuthCheck(
          ok: true,
          statusCode: res.statusCode,
          elapsedMs: sw.elapsedMilliseconds,
        );
      }
      return GeminiAuthCheck(
        ok: false,
        statusCode: res.statusCode,
        errorType: _extractErrorType(text),
        elapsedMs: sw.elapsedMilliseconds,
      );
    } on TimeoutException {
      return GeminiAuthCheck(
        ok: false,
        statusCode: 0,
        errorType: 'TIMEOUT',
        elapsedMs: sw.elapsedMilliseconds,
      );
    } on SocketException {
      return GeminiAuthCheck(
        ok: false,
        statusCode: 0,
        errorType: 'NETWORK_ERROR',
        elapsedMs: sw.elapsedMilliseconds,
      );
    } finally {
      http.close(force: true);
    }
  }

  /// OpenAPI-subset schema accepted by Gemini `generationConfig.responseSchema`.
  static Map<String, dynamic> get responseSchema =>
      toGeminiResponseSchema(ClaudeLabelExtractor.schema);

  /// Parses a full Gemini `generateContent` JSON envelope into an [Extraction].
  /// Exposed for unit testing without network calls.
  static Extraction parseResponse(String responseBody, int elapsedMs) {
    final decoded = jsonDecode(responseBody);
    if (decoded is! Map<String, dynamic>) {
      throw ExtractionException('Malformed response (not a JSON object)');
    }
    final cands = (decoded['candidates'] as List?) ?? const [];
    if (cands.isEmpty) {
      final promptFeedback = decoded['promptFeedback'];
      final reason = promptFeedback is Map
          ? promptFeedback['blockReason']?.toString()
          : null;
      throw ExtractionException(
        reason == null ? 'Model declined' : 'Model declined ($reason)',
      );
    }
    final c = cands.first as Map<String, dynamic>;
    final finishReason = c['finishReason']?.toString();
    if (finishReason == 'MAX_TOKENS') {
      throw ExtractionException('Output cut off (MAX_TOKENS)');
    }
    if (finishReason == 'SAFETY' || finishReason == 'RECITATION') {
      throw ExtractionException('Model stopped ($finishReason)');
    }
    final parts = ((c['content'] as Map?)?['parts'] as List?) ?? const [];
    final out = parts
        .whereType<Map>()
        .map((p) => p['text'])
        .whereType<String>()
        .join();
    if (out.isEmpty) {
      throw ExtractionException('No text in response');
    }
    try {
      return Extraction.parse(out, elapsedMs);
    } on FormatException catch (e) {
      throw ExtractionException(
        'Malformed extraction (FormatException: ${e.message})',
      );
    } on TypeError catch (_) {
      throw ExtractionException('Malformed extraction (TypeError)');
    }
  }

  @override
  Future<Extraction> extract(Uint8List jpeg) =>
      extractMultiple([LabelImage(bytes: jpeg)]);

  @override
  Future<Extraction> extractMultiple(List<LabelImage> images) async {
    if (images.isEmpty) {
      throw ExtractionException('No images provided');
    }
    for (var attempt = 0; ; attempt++) {
      try {
        return await _once(images);
      } on _Transient catch (e) {
        if (attempt >= 1) throw ExtractionException(e.message);
        await Future<void>.delayed(const Duration(milliseconds: 800));
      }
    }
  }

  Future<Extraction> _once(List<LabelImage> images) async {
    final sw = Stopwatch()..start();
    final parts = <Map<String, dynamic>>[
      for (var i = 0; i < images.length; i++) ...[
        {'text': _photoLabel(i, images[i])},
        {
          'inline_data': {
            'mime_type': detectImageMimeType(images[i].bytes),
            'data': base64Encode(images[i].bytes),
          },
        },
      ],
      {'text': ClaudeLabelExtractor.prompt},
    ];

    final body = jsonEncode({
      'contents': [
        {
          'role': 'user',
          'parts': parts,
        },
      ],
      'generationConfig': {
        'temperature': 0,
        'responseMimeType': 'application/json',
        'responseSchema': responseSchema,
      },
    });

    final http = HttpClient()..connectionTimeout = timeout;
    try {
      final req = await http.postUrl(_uri).timeout(timeout);
      req.headers
        ..contentType = ContentType.json
        ..set('x-goog-api-key', apiKey);
      req.add(utf8.encode(body));
      final res = await req.close().timeout(timeout);
      final text = await res.transform(utf8.decoder).join().timeout(timeout);

      if (res.statusCode == 429 || res.statusCode >= 500) {
        final errType = _extractErrorType(text);
        throw _Transient(
          'Gemini API ${res.statusCode}${errType == null ? '' : ' ($errType)'}',
        );
      }
      if (res.statusCode != 200) {
        // Log status code and error type/status only — never key or body.
        final errType = _extractErrorType(text);
        throw ExtractionException(
          'Gemini API ${res.statusCode}${errType == null ? '' : ' ($errType)'}',
        );
      }
      return parseResponse(text, sw.elapsedMilliseconds);
    } on TimeoutException {
      throw _Transient('Gemini API timeout');
    } on SocketException catch (e) {
      throw _Transient('Network error (${e.osError?.errorCode ?? "socket"})');
    } on FormatException catch (_) {
      throw ExtractionException('Malformed response (FormatException)');
    } finally {
      http.close(force: true);
    }
  }
}

/// Reads a label through OpenRouter's OpenAI-compatible chat API.
///
/// Extraction only: the reply goes through the same [Extraction.parse] and then
/// the Dart rule engine. The key is a server-side password (`openRouterApiKey`)
/// and is sent only in the Authorization header.
class OpenRouterLabelExtractor implements LabelExtractor {
  final String apiKey;
  final String model;
  final Duration timeout;
  final Uri endpoint;
  final String providerName;
  final bool useFallbacks;
  final bool jsonObjectOnly;
  final bool noResponseFormat;
  final int? maxImageSide;
  final int? maxImages;
  final int maxOutputTokens;
  final Duration batchDelay;

  /// When true, photos beyond [maxImages] are not sent (keeps the request
  /// short enough to stay under gateway timeouts on slow free tiers).
  final bool dropExtraImages;
  OpenRouterLabelExtractor(
    String apiKey, {
    this.model = defaultModel,
    this.timeout = const Duration(seconds: 90),
    Uri? endpoint,
    this.providerName = 'OpenRouter',
    this.useFallbacks = true,
    this.jsonObjectOnly = false,
    this.noResponseFormat = false,
    this.maxImageSide,
    this.maxImages,
    this.maxOutputTokens = 4096,
    this.batchDelay = const Duration(seconds: 12),
    this.dropExtraImages = false,
  }) : apiKey = apiKey.trim(),
       endpoint = endpoint ?? _uri;

  /// xAI (Grok) speaks the same OpenAI-style chat API, so it reuses this class.
  factory OpenRouterLabelExtractor.xai(String apiKey, {String? model}) =>
      OpenRouterLabelExtractor(
        apiKey,
        model: model ?? xaiDefaultModel,
        endpoint: Uri.parse('https://api.x.ai/v1/chat/completions'),
        providerName: 'xAI',
        useFallbacks: false,
      );

  /// Mistral also speaks the OpenAI-style chat API and accepts images.
  factory OpenRouterLabelExtractor.mistral(String apiKey, {String? model}) =>
      OpenRouterLabelExtractor(
        apiKey,
        model: model ?? mistralDefaultModel,
        endpoint: Uri.parse('https://api.mistral.ai/v1/chat/completions'),
        providerName: 'Mistral',
        useFallbacks: false,
        jsonObjectOnly: true,
      );

  /// Groq (free tier, OpenAI-style API, vision models).
  factory OpenRouterLabelExtractor.groq(String apiKey, {String? model}) =>
      OpenRouterLabelExtractor(
        apiKey,
        model: model ?? groqDefaultModel,
        endpoint: Uri.parse('https://api.groq.com/openai/v1/chat/completions'),
        providerName: 'Groq',
        useFallbacks: false,
        jsonObjectOnly: true,
        maxImageSide: 1280,
        maxImages: 2,
        maxOutputTokens: 900,
        batchDelay: const Duration(seconds: 62),
        dropExtraImages: true,
      );

  /// Cohere Command A Vision via the native v2 chat API (Bearer auth).
  factory OpenRouterLabelExtractor.cohere(String apiKey, {String? model}) =>
      OpenRouterLabelExtractor(
        apiKey,
        model: model ?? cohereDefaultModel,
        endpoint: Uri.parse('https://api.cohere.com/v2/chat'),
        providerName: 'Cohere',
        useFallbacks: false,
        noResponseFormat: true,
      );

  static const cohereDefaultModel = 'command-a-vision-07-2025';
  static const groqDefaultModel = 'meta-llama/llama-4-scout-17b-16e-instruct';
  static const mistralDefaultModel = 'mistral-small-latest';
  static const xaiDefaultModel = 'grok-4.20-non-reasoning';

  static const defaultModel = 'nvidia/nemotron-3.5-super-vl:free';

  /// Tried in order by OpenRouter when the first model errors or is rate-limited.
  static const fallbackModels = [
    'google/gemma-4-31b-it:free',
    'google/gemma-4-26b-a4b-it:free',
  ];
  static final _uri = Uri.parse(
    'https://openrouter.ai/api/v1/chat/completions',
  );

  /// For providers that cannot enforce a JSON schema, spell it out in the prompt.
  static String get schemaInstruction =>
      'Return ONLY one JSON object (no prose, no markdown) that validates '
      'against this JSON Schema. Use exactly these keys and enum values. '
      'Read every visible line of text carefully before answering: if you can '
      'see the text, return status "found" with the value and the verbatim '
      'evidence. Use "unreadable" ONLY when the text is truly hidden or '
      'illegible, never as a default. A phone number, e-mail, "Made in India", '
      '"Marketed by"/"Manufactured by" blocks and "Net Quantity" lines are '
      'declarations: report them.\n'
      '${jsonEncode(ClaudeLabelExtractor.schema)}';

  /// Builds the request body. Exposed for unit tests (no network).
  static Map<String, dynamic> buildBody(
    List<LabelImage> images, {
    String model = defaultModel,
    bool useFallbacks = true,
    bool jsonObjectOnly = false,
    bool noResponseFormat = false,
    int? maxImageSide,
    int maxOutputTokens = 4096,
  }) => {
    'model': model,
    if (useFallbacks)
      'models': [model, ...OpenRouterLabelExtractor.fallbackModels],
    'temperature': 0,
    'max_tokens': 4096,
    'messages': [
      {
        'role': 'user',
        'content': [
          for (var i = 0; i < images.length; i++) ...[
            {'type': 'text', 'text': _photoLabel(i, images[i])},
            {
              'type': 'image_url',
              'image_url': {
                if (noResponseFormat) 'detail': 'high',
                'url':
                    'data:${_mimeAndBytes(images[i], maxImageSide).$1};base64,'
                    '${base64Encode(_mimeAndBytes(images[i], maxImageSide).$2)}',
              },
            },
          ],
          {
            'type': 'text',
            'text': (noResponseFormat || jsonObjectOnly)
                ? '${ClaudeLabelExtractor.prompt}\n\n$schemaInstruction'
                : ClaudeLabelExtractor.prompt,
          },
        ],
      },
    ],
    if (!noResponseFormat)
      'response_format': jsonObjectOnly
          ? {'type': 'json_object'}
          : {
              'type': 'json_schema',
              'json_schema': {
                'name': 'label_extraction',
                'strict': false,
                'schema': ClaudeLabelExtractor.schema,
              },
            },
  };

  /// Parses a chat-completions envelope into an [Extraction]. Exposed for tests.
  static Extraction parseResponse(String responseBody, int elapsedMs) {
    final decoded = jsonDecode(responseBody);
    if (decoded is! Map<String, dynamic>) {
      throw ExtractionException('Malformed response (not a JSON object)');
    }
    var out = '';
    final msg = decoded['message'];
    if (msg is Map && msg['content'] is List) {
      // Cohere v2 shape: message.content[] of {type: text, text: ...}.
      if (decoded['finish_reason'] == 'MAX_TOKENS') {
        throw ExtractionException('Output cut off (MAX_TOKENS)');
      }
      out = (msg['content'] as List)
          .whereType<Map>()
          .map((c) => c['text'])
          .whereType<String>()
          .join()
          .trim();
    } else {
      final choices = (decoded['choices'] as List?) ?? const [];
      if (choices.isEmpty) {
        throw ExtractionException('Model returned no choices');
      }
      final choice = choices.first as Map<String, dynamic>;
      if (choice['finish_reason'] == 'length') {
        throw ExtractionException('Output cut off (length)');
      }
      out = ((choice['message'] as Map?)?['content'])?.toString().trim() ?? '';
    }
    if (out.isEmpty) throw ExtractionException('No text in response');
    // Some models wrap JSON in a markdown fence or add a preamble.
    final fence = RegExp(r'```(?:json)?\s*([\s\S]*?)```').firstMatch(out);
    if (fence != null) {
      out = fence.group(1)!.trim();
    } else if (!out.startsWith('{')) {
      final a = out.indexOf('{');
      final b = out.lastIndexOf('}');
      if (a >= 0 && b > a) out = out.substring(a, b + 1);
    }
    try {
      return Extraction.parse(out, elapsedMs);
    } on FormatException catch (e) {
      throw ExtractionException(
        'Malformed extraction (FormatException: ${e.message})',
      );
    } on TypeError catch (_) {
      throw ExtractionException('Malformed extraction (TypeError)');
    }
  }

  @override
  Future<Extraction> extract(Uint8List jpeg) =>
      extractMultiple([LabelImage(bytes: jpeg)]);

  @override
  Future<Extraction> extractMultiple(List<LabelImage> images) async {
    if (images.isEmpty) throw ExtractionException('No images provided');
    final cap = maxImages;
    if (cap != null && dropExtraImages && images.length > cap) {
      return _extractBatch(images.sublist(0, cap));
    }
    if (cap == null || images.length <= cap) return _extractBatch(images);
    // Provider limits images per request: read in batches, then merge.
    final parts = <Extraction>[];
    final offsets = <int>[];
    for (var i = 0; i < images.length; i += cap) {
      if (i > 0) await Future<void>.delayed(batchDelay);
      offsets.add(i);
      parts.add(
        await _extractBatch(images.sublist(i, min(i + cap, images.length))),
      );
    }
    return mergeExtractions(parts, offsets);
  }

  /// Merges per-batch extractions: for each field the best evidence wins
  /// (found > absent > unreadable, then higher confidence). Exposed for tests.
  static Extraction mergeExtractions(
    List<Extraction> parts,
    List<int> offsets,
  ) {
    int rank(String? s) => s == 'found' ? 2 : (s == 'absent' ? 1 : 0);
    final best = <String, Map<String, dynamic>>{};
    for (var p = 0; p < parts.length; p++) {
      for (final f in parts[p].fields) {
        final key = f['key']?.toString() ?? '';
        final c = Map<String, dynamic>.from(f);
        if (c['photo_index'] is int) {
          c['photo_index'] = (c['photo_index'] as int) + offsets[p];
        }
        final cur = best[key];
        final better =
            cur == null ||
            rank(c['status']?.toString()) > rank(cur['status']?.toString()) ||
            (rank(c['status']?.toString()) == rank(cur['status']?.toString()) &&
                ((c['confidence'] as num?) ?? 0) >
                    ((cur['confidence'] as num?) ?? 0));
        if (better) best[key] = c;
      }
    }
    final cat = parts
        .map((e) => e.categoryGuess)
        .firstWhere((c) => c != 'other', orElse: () => 'other');
    return Extraction(
      fields: best.values.toList(),
      stickers: [for (final e in parts) ...e.stickers],
      imageUsable: parts.any((e) => e.imageUsable),
      imageIssue: parts
          .map((e) => e.imageIssue)
          .whereType<String>()
          .firstOrNull,
      packFullyVisible: parts.any((e) => e.packFullyVisible),
      categoryGuess: cat,
      rawJson: parts.last.rawJson,
      elapsedMs: parts.fold(0, (a, e) => a + e.elapsedMs),
    );
  }

  Future<Extraction> _extractBatch(List<LabelImage> images) async {
    for (var attempt = 0; ; attempt++) {
      try {
        return await _once(images);
      } on _Transient catch (e) {
        if (attempt >= 3) throw ExtractionException(e.message);
        await Future<void>.delayed(Duration(seconds: 3 * (attempt + 1)));
      }
    }
  }

  Future<Extraction> _once(List<LabelImage> images) async {
    final sw = Stopwatch()..start();
    final body = jsonEncode(
      buildBody(
        images,
        model: model,
        useFallbacks: useFallbacks,
        jsonObjectOnly: jsonObjectOnly,
        noResponseFormat: noResponseFormat,
      ),
    );
    final http = HttpClient()..connectionTimeout = timeout;
    try {
      final req = await http.postUrl(endpoint).timeout(timeout);
      req.headers
        ..contentType = ContentType.json
        ..set('Authorization', 'Bearer $apiKey')
        ..set('X-Title', 'Nirikshak');
      req.add(utf8.encode(body));
      final res = await req.close().timeout(timeout);
      final text = await res.transform(utf8.decoder).join().timeout(timeout);
      if (res.statusCode == 429 || res.statusCode >= 500) {
        throw _Transient(
          '$providerName API ${res.statusCode}${_providerMessage(text)}',
        );
      }
      if (res.statusCode != 200) {
        // Status only; never echo the body or key.
        throw ExtractionException(
          '$providerName API ${res.statusCode}${_providerMessage(text)}',
        );
      }
      return parseResponse(text, sw.elapsedMilliseconds);
    } on TimeoutException {
      throw _Transient('$providerName API timeout');
    } on SocketException catch (e) {
      throw _Transient('Network error (${e.osError?.errorCode ?? "socket"})');
    } on FormatException catch (_) {
      throw ExtractionException('Malformed response (FormatException)');
    } finally {
      http.close(force: true);
    }
  }
}
