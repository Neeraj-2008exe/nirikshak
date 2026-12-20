// Dev-only diagnostic script to test Gemini label extraction locally.
//
// Usage:
//   dart run tool/try_gemini.dart [path-or-glob...]
//
// Defaults to test/fixtures/labels/*.{jpg,jpeg,png,webp}.
// Reads `geminiApiKey` from config/passwords.yaml (never prints it).

import 'dart:io';
import 'dart:typed_data';

import 'package:nirikshak_server/src/extraction/label_extractor.dart';

Future<void> main(List<String> args) async {
  final apiKey = _readGeminiKey('config/passwords.yaml');
  if (apiKey == null || apiKey.isEmpty) {
    stderr.writeln('ERROR: geminiApiKey not found in config/passwords.yaml');
    exitCode = 1;
    return;
  }
  stdout.writeln('Loaded geminiApiKey (len=${apiKey.length})');

  final extractor = GeminiLabelExtractor(apiKey);
  stdout.writeln('\n=== Connectivity & Auth Check ===');
  final check = await extractor.checkConnectivity();
  stdout.writeln('Result: $check');
  if (!check.ok) {
    if (check.errorType?.contains('ACCESS_TOKEN_TYPE_UNSUPPORTED') ?? false) {
      stderr.writeln(
        'Hint: Google returned ACCESS_TOKEN_TYPE_UNSUPPORTED for this key via '
        'x-goog-api-key. Check Google Cloud Console -> APIs & Services -> '
        'Credentials -> API restrictions: ensure "Generative Language API" '
        '(generativelanguage.googleapis.com) is allowed (NOT just "Gemini API"), '
        'or wait ~60s after creating a new AQ. key and retry.',
      );
    }
    exitCode = 1;
    return;
  }

  final files = _resolveImages(args);
  if (files.isEmpty) {
    stdout.writeln('No images found in test/fixtures/labels/.');
    stdout.writeln(
      'Pass image paths as arguments, or add *.jpg to test/fixtures/labels/.',
    );
    return;
  }

  for (final file in files) {
    stdout.writeln('\n=== ${file.uri.pathSegments.last} ===');
    final bytes = await file.readAsBytes();
    final mime = detectImageMimeType(bytes);
    stdout.writeln(
      'Size: ${(bytes.length / 1024).toStringAsFixed(1)} KB, mime: $mime',
    );

    try {
      final result = await extractor.extract(Uint8List.fromList(bytes));
      stdout.writeln('Status: 200 OK (${result.elapsedMs} ms)');
      stdout.writeln(
        'imageUsable: ${result.imageUsable} (${result.imageIssue ?? "none"})',
      );
      stdout.writeln('packFullyVisible: ${result.packFullyVisible}');
      stdout.writeln('categoryGuess: ${result.categoryGuess}');
      stdout.writeln('stickers: ${result.stickers.length}');
      for (final f in result.fields) {
        final key = f['key'];
        final status = f['status'];
        final value = f['value'];
        final conf = f['confidence'];
        final photoIdx = f['photo_index'];
        final idxLabel = photoIdx == null ? '' : ' [photo #$photoIdx]';
        stdout.writeln('  - $key: $status "$value" (conf=$conf)$idxLabel');
      }
    } on ExtractionException catch (e) {
      stdout.writeln('FAILED: ${e.message}');
    }
  }
}

String? _readGeminiKey(String path) {
  final file = File(path);
  if (!file.existsSync()) return null;
  // Look under `shared:` or `development:` or top-level for geminiApiKey.
  for (final line in file.readAsLinesSync()) {
    final trimmed = line.trim();
    if (trimmed.startsWith('#') || !trimmed.contains(':')) continue;
    final idx = trimmed.indexOf(':');
    final key = trimmed.substring(0, idx).trim();
    if (key == 'geminiApiKey') {
      var val = trimmed.substring(idx + 1).trim();
      // Strip inline YAML comment if unquoted.
      if (!val.startsWith('"') && !val.startsWith("'")) {
        final hash = val.indexOf(' #');
        if (hash >= 0) val = val.substring(0, hash).trim();
      }
      if ((val.startsWith('"') && val.endsWith('"')) ||
          (val.startsWith("'") && val.endsWith("'"))) {
        val = val.substring(1, val.length - 1).trim();
      }
      return val;
    }
  }
  return null;
}

List<File> _resolveImages(List<String> args) {
  final exts = {'.jpg', '.jpeg', '.png', '.webp'};
  bool isImg(File f) {
    final lower = f.path.toLowerCase();
    return exts.any(lower.endsWith);
  }

  if (args.isNotEmpty) {
    final out = <File>[];
    for (final a in args) {
      final f = File(a);
      if (f.existsSync() && isImg(f)) {
        out.add(f);
      } else {
        final d = Directory(a);
        if (d.existsSync()) {
          out.addAll(
            d.listSync().whereType<File>().where(isImg).toList()
              ..sort((x, y) => x.path.compareTo(y.path)),
          );
        }
      }
    }
    return out;
  }

  final dir = Directory('test/fixtures/labels');
  if (!dir.existsSync()) return const [];
  final files = dir.listSync().whereType<File>().where(isImg).toList()
    ..sort((x, y) => x.path.compareTo(y.path));
  return files;
}
