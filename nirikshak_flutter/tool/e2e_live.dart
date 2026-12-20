// Dev-only: runs real photos through the RUNNING server (extract -> confirm ->
// rule engine -> dashboard) and prints the result. Usage:
//   dart run tool/e2e_live.dart photo1 [photo2]
import 'dart:io';
import 'dart:typed_data';

import 'package:nirikshak_client/nirikshak_client.dart';

Future<void> main(List<String> args) async {
  final client = Client(
    Platform.environment['API'] ?? 'http://localhost:8080/',
    connectionTimeout: const Duration(seconds: 180),
  );
  final stores = await client.store.list();
  stdout.writeln('stores: ${stores.length}; using "${stores.first.name}"');
  final images = [
    for (final a in args) ByteData.sublistView(File(a).readAsBytesSync()),
  ];
  final surfaces = [
    for (var i = 0; i < images.length; i++)
      i == 0 ? PhotoSurface.front : PhotoSurface.back,
  ];
  final kinds = [for (final _ in images) PhotoKind.wholePanel];
  final insp = await client.inspection
      .extractPhotos(stores.first.id!, images, surfaces, kinds);
  stdout.writeln('extract: status=${insp.status.name} id=${insp.id} '
      'ms=${insp.extractionMs} fields=${insp.labelFields?.length}');
  final fields = insp.labelFields ?? [];
  for (final f in fields) {
    if (f.status == FieldStatus.found) stdout.writeln('  ${f.key}: ${f.value}');
  }
  final res = await client.inspection
      .confirmAndEvaluate(insp.id!, fields, null);
  stdout.writeln('OUTCOME: ${res.inspection.outcome?.name} '
      '(rules v${res.inspection.ruleSetVersion})');
  for (final f in res.findings) {
    stdout.writeln('  [${f.outcome.name}] ${f.ruleCode} ${f.title}: ${f.message}');
  }
}
