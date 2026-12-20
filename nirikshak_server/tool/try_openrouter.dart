// Dev-only live check: sends real photos to OpenRouter and prints the fields.
//
// Usage: dart run tool/try_openrouter.dart photo1.jpg [photo2.jpg ...]
// Reads `openRouterApiKey` from config/passwords.yaml (development section).
// Never prints the key.

import 'dart:io';

import 'package:nirikshak_server/src/extraction/label_extractor.dart';

Future<void> main(List<String> args) async {
  final yaml = File('config/passwords.yaml').readAsStringSync();
  final m = RegExp(r'''^\s*openRouterApiKey:\s*['"]?([^'"\s]+)''', multiLine: true)
      .firstMatch(yaml);
  if (m == null) {
    stderr.writeln('openRouterApiKey not found in config/passwords.yaml');
    exitCode = 1;
    return;
  }
  if (args.isEmpty) {
    stderr.writeln('Pass at least one photo path.');
    exitCode = 1;
    return;
  }
  final images = [
    for (final a in args) LabelImage(bytes: File(a).readAsBytesSync()),
  ];
  final x = await OpenRouterLabelExtractor(m.group(1)!).extractMultiple(images);
  stdout.writeln('model=${OpenRouterLabelExtractor.defaultModel} '
      'elapsedMs=${x.elapsedMs} usable=${x.imageUsable} '
      'category=${x.categoryGuess}');
  for (final f in x.fields) {
    stdout.writeln('${f['key']}: ${f['status']} | ${f['value']} | '
        'conf=${f['confidence']}');
  }
}
