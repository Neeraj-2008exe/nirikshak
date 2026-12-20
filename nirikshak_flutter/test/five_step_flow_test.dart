import 'dart:typed_data';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nirikshak/app/theme.dart';
import 'package:nirikshak/data/inspection_flow_state.dart';
import 'package:nirikshak/screens/capture_screen.dart';
import 'package:nirikshak/screens/context_screen.dart';
import 'package:nirikshak/widgets/finding_card.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

Store _store() => Store(
  id: 1,
  name: 'Sharma Kirana Stores',
  district: 'Pune',
  address: 'Karve Road, Kothrud',
  lat: 18.5,
  lng: 73.8,
);

void main() {
  testWidgets('ContextScreen shows STEP 1 OF 5 and updates import status', (tester) async {
    InspectionContext? updated;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: ContextScreen(
            store: _store(),
            initialContext: defaultInspectionContext(_store()),
            onChanged: (c) => updated = c,
            onContinue: (c) => updated = c,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('STEP 1 OF 5'), findsOneWidget);
    expect(find.text('Ordinary retail package'), findsOneWidget);
    await tester.ensureVisible(find.text('Imported'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Imported'));
    await tester.pumpAndSettle();
    expect(updated?.importStatus, ImportStatus.imported);
  });

  testWidgets('CaptureScreen shows surface checklist, counter, and Analyze N photos', (tester) async {
    // Valid 1x1 transparent PNG.
    final photo = CapturedPhoto(
      bytes: Uint8List.fromList([
        0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A,
        0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52,
        0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
        0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4,
        0x89, 0x00, 0x00, 0x00, 0x0A, 0x49, 0x44, 0x41,
        0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
        0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00,
        0x00, 0x00, 0x00, 0x49, 0x45, 0x4E, 0x44, 0xAE,
        0x42, 0x60, 0x82,
      ]),
      surface: PhotoSurface.front,
      kind: PhotoKind.wholePanel,
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: CaptureScreen(
            store: _store(),
            photos: [photo, photo.copyWith(surface: PhotoSurface.back)],
            measuredNetQty: null,
            onPhotoAdded: (_, _, _) {},
            onPhotoRemoved: (_) {},
            onMeasuredQtyChanged: (_) {},
            onAnalyze: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('STEP 2 OF 5'), findsOneWidget);
    expect(find.text('2 photos'), findsOneWidget);
    expect(find.text('Analyze 2 photos'), findsOneWidget);
    expect(find.text('Upload from gallery'), findsOneWidget);
  });

  testWidgets('FindingCard displays Pass, Fail, Not yet observed, and Needs context (?)', (tester) async {
    Finding f(String code, Outcome o, CoverageStatus c) => Finding(
      inspectionId: 1,
      ruleCode: code,
      title: 'Rule $code',
      legalRef: 'Rule 6',
      outcome: o,
      message: 'msg $code',
      retakeHint: c == CoverageStatus.notYetObserved ? 'Capture the back panel' : null,
      coverage: c,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: ListView(
            children: [
              FindingCard(finding: f('R1', Outcome.passed, CoverageStatus.pass)),
              FindingCard(finding: f('R8', Outcome.potentialNonCompliance, CoverageStatus.fail)),
              FindingCard(finding: f('R9', Outcome.evidenceNeeded, CoverageStatus.notYetObserved)),
              FindingCard(finding: f('R2', Outcome.evidenceNeeded, CoverageStatus.needsContext)),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Pass'), findsOneWidget);
    expect(find.text('Fail'), findsOneWidget);
    expect(find.text('Not yet observed'), findsOneWidget);
    expect(find.text('Needs context (?)'), findsOneWidget);
    expect(find.text('Capture the back panel'), findsOneWidget);
  });
}
