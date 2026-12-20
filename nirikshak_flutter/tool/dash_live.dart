import 'dart:io';
import 'package:nirikshak_client/nirikshak_client.dart';

Future<void> main() async {
  final c = Client(Platform.environment['API'] ?? 'http://localhost:8080/');
  final lb = await c.dashboard.leaderboard(5);
  stdout.writeln('LEADERBOARD (risk 0-10):');
  for (final s in lb) {
    stdout.writeln('  ${s.name}: risk=${s.toJson()['riskScore']}');
  }
  final rep = await c.dashboard.repeatOffenders();
  stdout.writeln('repeat offenders: ${rep.length}');
  final g = await c.inspection.gallery(null, null, 20, 0);
  stdout.writeln('gallery rows: ${g.length}');
}
