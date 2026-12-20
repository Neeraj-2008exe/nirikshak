// Dev-only live check: sends real photos to OpenRouter and prints the fields.
//
// Usage: dart run tool/try_openrouter.dart photo1.jpg [photo2.jpg ...]
// Reads `openRouterApiKey` from config/passwords.yaml (development section).
// Never prints the key.

import 'dart:io';

import 'package:nirikshak_server/src/extraction/label_extractor.dart';

Future<void> main(List<String> args) async {
  final yaml = File('config/passwords.yaml').readAsStringSync();
  String? read(String name) => RegExp(
    '^\\s*$name:\\s*[\'"]?([^\'"\\s]+)',
    multiLine: true,
  ).firstMatch(yaml)?.group(1);
  final cohereKey = read('cohereApiKey');
  final groqKey = read('groqApiKey');
  final mistralKey = read('mistralApiKey');
  final xaiKey = read('xaiApiKey');
  final orKey = read('openRouterApiKey');
  if (cohereKey == null &&
      groqKey == null &&
      mistralKey == null &&
      xaiKey == null &&
      orKey == null) {
    stderr.writeln('xaiApiKey / openRouterApiKey not found in passwords.yaml');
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
  final ex = cohereKey != null
      ? OpenRouterLabelExtractor.cohere(cohereKey, model: read('cohereModel'))
      : groqKey != null
      ? OpenRouterLabelExtractor.groq(groqKey, model: read('groqModel'))
      : mistralKey != null
      ? OpenRouterLabelExtractor.mistral(
          mistralKey,
          model: read('mistralModel'),
        )
      : xaiKey != null
      ? OpenRouterLabelExtractor.xai(xaiKey, model: read('xaiModel'))
      : OpenRouterLabelExtractor(orKey!);
  final x = await ex.extractMultiple(images);
  stdout.writeln(
    'provider=${ex.providerName} model=${ex.model} '
    'elapsedMs=${x.elapsedMs} usable=${x.imageUsable} '
    'category=${x.categoryGuess}',
  );
  for (final f in x.fields) {
    stdout.writeln(
      '${f['key']}: ${f['status']} | ${f['value']} | '
      'conf=${f['confidence']}',
    );
  }
}
