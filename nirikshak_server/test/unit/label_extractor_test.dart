import 'dart:convert';
import 'dart:typed_data';

import 'package:nirikshak_server/src/extraction/label_extractor.dart';
import 'package:test/test.dart';

void main() {
  group('toGeminiResponseSchema', () {
    test('strips additionalProperties and converts nullable union types', () {
      final input = {
        r'$schema': 'https://json-schema.org/draft/2020-12/schema',
        'type': 'object',
        'additionalProperties': false,
        'properties': {
          'note': {
            'type': ['string', 'null'],
          },
          'nested': {
            'type': 'array',
            'items': {
              'type': 'object',
              'additionalProperties': false,
              'properties': {
                'count': {'type': 'integer'},
              },
            },
          },
        },
      };

      final converted = toGeminiResponseSchema(input);
      expect(converted.containsKey('additionalProperties'), isFalse);
      expect(converted.containsKey(r'$schema'), isFalse);
      final props = converted['properties'] as Map<String, dynamic>;
      expect(props['note'], {'type': 'string', 'nullable': true});
      final items =
          (props['nested'] as Map<String, dynamic>)['items']
              as Map<String, dynamic>;
      expect(items.containsKey('additionalProperties'), isFalse);
    });

    test('converted label schema has no additionalProperties anywhere', () {
      final encoded = jsonEncode(GeminiLabelExtractor.responseSchema);
      expect(encoded.contains('additionalProperties'), isFalse);
      expect(encoded.contains('photo_index'), isTrue);
    });
  });

  group('detectImageMimeType', () {
    test('detects jpeg, png, webp from magic bytes', () {
      expect(
        detectImageMimeType(Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xE0])),
        'image/jpeg',
      );
      expect(
        detectImageMimeType(
          Uint8List.fromList([0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A]),
        ),
        'image/png',
      );
      expect(
        detectImageMimeType(
          Uint8List.fromList([
            0x52,
            0x49,
            0x46,
            0x46,
            0,
            0,
            0,
            0,
            0x57,
            0x45,
            0x42,
            0x50,
          ]),
        ),
        'image/webp',
      );
    });
  });

  group('GeminiLabelExtractor.parseResponse', () {
    test(
      'parses recorded Gemini envelope with fields, photo_index, stickers',
      () {
        final inner = jsonEncode({
          'fields': [
            {
              'key': 'brand',
              'status': 'found',
              'value': 'FreshSip',
              'confidence': 0.96,
              'evidence': 'FreshSip',
              'source': 'printed',
              'photo_index': 0,
            },
            {
              'key': 'net_quantity',
              'status': 'found',
              'value': '500 ml',
              'confidence': 0.94,
              'evidence': 'Net Qty: 500 ml',
              'source': 'printed',
              'photo_index': 0,
            },
            {
              'key': 'mrp',
              'status': 'found',
              'value': '₹20.00 (incl. of all taxes)',
              'confidence': 0.91,
              'evidence': 'MRP ₹20.00 incl. of all taxes',
              'source': 'sticker',
              'photo_index': 1,
            },
          ],
          'stickers': [
            {
              'covers_field': 'mrp',
              'sticker_text': 'MRP ₹20.00',
              'sticker_mrp': '20.00',
              'underlying_mrp': '15.00',
              'original_visible': true,
            },
          ],
          'image_quality': {'usable': true, 'issue': 'none'},
          'pack_fully_visible': false,
          'category_guess': 'beverage',
        });

        final envelope = jsonEncode({
          'candidates': [
            {
              'content': {
                'parts': [
                  {'text': inner},
                ],
              },
              'finishReason': 'STOP',
            },
          ],
        });

        final parsed = GeminiLabelExtractor.parseResponse(envelope, 420);
        expect(parsed.elapsedMs, 420);
        expect(parsed.imageUsable, isTrue);
        expect(parsed.imageIssue, isNull);
        expect(parsed.packFullyVisible, isFalse);
        expect(parsed.categoryGuess, 'beverage');
        expect(parsed.fields, hasLength(3));
        expect(parsed.fields[2]['key'], 'mrp');
        expect(parsed.fields[2]['photo_index'], 1);
        expect(parsed.stickers, hasLength(1));
        expect(parsed.stickers.first['sticker_mrp'], '20.00');
      },
    );

    test('throws ExtractionException on MAX_TOKENS and empty candidates', () {
      expect(
        () => GeminiLabelExtractor.parseResponse(
          jsonEncode({
            'candidates': [
              {'finishReason': 'MAX_TOKENS'},
            ],
          }),
          10,
        ),
        throwsA(isA<ExtractionException>()),
      );
      expect(
        () => GeminiLabelExtractor.parseResponse(
          jsonEncode({
            'candidates': [],
            'promptFeedback': {'blockReason': 'SAFETY'},
          }),
          10,
        ),
        throwsA(isA<ExtractionException>()),
      );
    });
  });

  group('GeminiLabelExtractor auth & error sanitization', () {
    test(
      'accepts AQ.-prefixed keys without prefix assumptions and trims whitespace',
      () {
        final extractor = GeminiLabelExtractor('  AQ.example.token  ');
        expect(extractor.apiKey, 'AQ.example.token');
      },
    );

    test(
      'sanitizeErrorType extracts status and reason without echoing message or key',
      () {
        final body = jsonEncode({
          'error': {
            'code': 401,
            'message': 'API key AQ.secret_do_not_leak is not valid',
            'status': 'UNAUTHENTICATED',
            'details': [
              {
                '@type': 'type.googleapis.com/google.rpc.ErrorInfo',
                'reason': 'ACCESS_TOKEN_TYPE_UNSUPPORTED',
              },
            ],
          },
        });
        final sanitized = GeminiLabelExtractor.sanitizeErrorType(body);
        expect(sanitized, 'UNAUTHENTICATED / ACCESS_TOKEN_TYPE_UNSUPPORTED');
        expect(sanitized!.contains('secret_do_not_leak'), isFalse);
        expect(sanitized.contains('AQ.'), isFalse);
      },
    );
  });

  group('OpenRouterLabelExtractor', () {
    final inner = jsonEncode({
      'fields': [
        {
          'key': 'net_quantity',
          'status': 'found',
          'value': '500 ml',
          'confidence': 0.9,
          'evidence': 'Net Qty: 500 ml',
          'source': 'printed',
          'photo_index': 0,
        },
        {
          'key': 'mrp',
          'status': 'not_found',
          'value': null,
          'confidence': 0.0,
          'evidence': null,
          'source': null,
          'photo_index': null,
        },
      ],
      'stickers': [],
      'image_quality': {'usable': true, 'issue': 'none'},
      'pack_fully_visible': true,
      'category_guess': 'beverage',
    });
    String envelope(String content, {String finish = 'stop'}) => jsonEncode({
      'choices': [
        {
          'message': {'role': 'assistant', 'content': content},
          'finish_reason': finish,
        },
      ],
    });

    test(
      'request carries every image as a data URL plus the shared prompt',
      () {
        final jpeg = Uint8List.fromList([0xFF, 0xD8, 0xFF, 1, 2, 3]);
        final body = OpenRouterLabelExtractor.buildBody([
          LabelImage(bytes: jpeg, surface: 'front'),
          LabelImage(bytes: jpeg, surface: 'back'),
        ]);
        expect(body['model'], 'nvidia/nemotron-3.5-super-vl:free');
        expect((body['models'] as List).length, greaterThan(1));
        final content =
            ((body['messages'] as List).first as Map)['content'] as List;
        final images = content.where((p) => p['type'] == 'image_url').toList();
        expect(images, hasLength(2));
        expect(
          (images.first['image_url'] as Map)['url'],
          startsWith('data:image/jpeg;base64,'),
        );
        expect((content.last as Map)['text'], ClaudeLabelExtractor.prompt);
        expect(jsonEncode(body), isNot(contains('Bearer')));
      },
    );

    test('parses plain, fenced and preamble-wrapped JSON', () {
      for (final c in [
        inner,
        '```json\n$inner\n```',
        'Here you go:\n$inner\nDone',
      ]) {
        final x = OpenRouterLabelExtractor.parseResponse(envelope(c), 10);
        expect(x.fields, hasLength(2));
        expect(x.fields.first['value'], '500 ml');
        expect(x.categoryGuess, 'beverage');
      }
    });

    test('rejects truncated, empty and malformed replies', () {
      expect(
        () => OpenRouterLabelExtractor.parseResponse(
          envelope(inner, finish: 'length'),
          1,
        ),
        throwsA(isA<ExtractionException>()),
      );
      expect(
        () => OpenRouterLabelExtractor.parseResponse(envelope(''), 1),
        throwsA(isA<ExtractionException>()),
      );
      expect(
        () => OpenRouterLabelExtractor.parseResponse(envelope('not json'), 1),
        throwsA(isA<ExtractionException>()),
      );
      expect(
        () => OpenRouterLabelExtractor.parseResponse('{"choices":[]}', 1),
        throwsA(isA<ExtractionException>()),
      );
    });

    test('parses the Cohere v2 reply shape and builds a no-format request', () {
      final env = jsonEncode({
        'finish_reason': 'COMPLETE',
        'message': {
          'role': 'assistant',
          'content': [
            {'type': 'text', 'text': '```json\n$inner\n```'},
          ],
        },
      });
      final x = OpenRouterLabelExtractor.parseResponse(env, 5);
      expect(x.fields.first['value'], '500 ml');
      final cut = jsonEncode({
        'finish_reason': 'MAX_TOKENS',
        'message': {
          'content': [
            {'type': 'text', 'text': '{'},
          ],
        },
      });
      expect(
        () => OpenRouterLabelExtractor.parseResponse(cut, 5),
        throwsA(isA<ExtractionException>()),
      );
      expect(
        OpenRouterLabelExtractor.cohere('k').endpoint.host,
        'api.cohere.com',
      );
      final body = OpenRouterLabelExtractor.buildBody(
        [
          LabelImage(bytes: Uint8List.fromList([0xFF, 0xD8, 0xFF])),
        ],
        useFallbacks: false,
        noResponseFormat: true,
      );
      expect(body.containsKey('response_format'), isFalse);
    });

    test(
      'xAI request has no OpenRouter fallback list and uses its own model',
      () {
        final ex = OpenRouterLabelExtractor.xai('k');
        expect(ex.providerName, 'xAI');
        expect(ex.endpoint.host, 'api.x.ai');
        final body = OpenRouterLabelExtractor.buildBody(
          [
            LabelImage(bytes: Uint8List.fromList([0xFF, 0xD8, 0xFF])),
          ],
          model: ex.model,
          useFallbacks: false,
        );
        expect(body.containsKey('models'), isFalse);
        expect(body['model'], OpenRouterLabelExtractor.xaiDefaultModel);
      },
    );
  });
}
