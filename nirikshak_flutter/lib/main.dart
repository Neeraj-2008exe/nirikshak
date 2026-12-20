// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app/motion.dart';
import 'app/theme.dart';
import 'client.dart';
import 'screens/officer_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  AppTheme.useBrandFont = true;
  AppMotion.loops = true;
  // Wait for Manrope so text is never measured in a fallback font first.
  await GoogleFonts.pendingFonts([
    for (final w in [
      FontWeight.w400,
      FontWeight.w500,
      FontWeight.w600,
      FontWeight.w700,
    ])
      GoogleFonts.manrope(fontWeight: w),
  ]);
  runApp(
    const ProviderScope(
      child: NirikshakApp(),
    ),
  );
}

/// Root widget for the Nirikshak Legal Metrology inspection app.
class NirikshakApp extends ConsumerWidget {
  const NirikshakApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return MaterialApp(
      title: 'Nirikshak',
      theme: AppTheme.light,
      themeMode: ThemeMode.light,
      // Sign-in removed for the demo: the server treats every caller as
      // the seeded demo supervisor.
      home: const OfficerGate(),
    );
  }
}
