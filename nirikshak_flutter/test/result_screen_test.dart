import 'dart:convert';
import 'dart:typed_data';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nirikshak/app/theme.dart';
import 'package:nirikshak/screens/result_screen.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

final Uint8List _oneByOnePng = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
);

InspectionResult _sampleResult() {
  final store = Store(
    id: 6,
    name: 'Sharma Kirana Stores, Kothrud',
    district: 'Pune',
    address: '14 Karve Road, Kothrud, Pune',
    lat: 18.5074,
    lng: 73.8077,
    riskScore: 5.8,
    inspectionCount: 10,
    flaggedCount: 3,
  );
  final inspection = Inspection(
    id: 101,
    officerId: 1,
    storeId: 6,
    imagePath: 'fake/101.jpg',
    status: InspectionStatus.evaluated,
    outcome: Outcome.potentialNonCompliance,
    ruleSetVersion: 2,
    createdAt: DateTime.utc(2026, 12, 19),
  );
  final findings = [
    Finding(
      inspectionId: 101,
      ruleCode: 'R8',
      title: 'Price sticker over MRP',
      legalRef: 'Rule 6(3)',
      outcome: Outcome.potentialNonCompliance,
      message: 'Higher-MRP sticker (₹55.00) over the printed ₹40.00',
    ),
    Finding(
      inspectionId: 101,
      ruleCode: 'R4',
      title: 'Manufacture date unclear',
      legalRef: 'Rule 6(1)(d)',
      outcome: Outcome.evidenceNeeded,
      message: 'Glare obscured the date strip.',
      retakeHint: 'Close-up of the date strip',
    ),
    Finding(
      inspectionId: 101,
      ruleCode: 'R1',
      title: 'Mandatory declarations present',
      legalRef: 'Rule 6(1)',
      outcome: Outcome.passed,
      message: 'Core declarations are readable.',
    ),
    Finding(
      inspectionId: 101,
      ruleCode: 'R10',
      title: 'Importer declaration',
      legalRef: 'Rule 6(1)(a)',
      outcome: Outcome.notApplicable,
      message: 'Domestic product.',
      advisory: true,
    ),
  ];
  return InspectionResult(
    inspection: inspection,
    store: store,
    findings: findings,
  );
}

void main() {
  testWidgets('renders grouped findings and mandatory footer at 360dp x 1.3', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: const TextScaler.linear(1.3),
            ),
            child: child ?? const SizedBox.shrink(),
          );
        },
        home: Scaffold(
          body: ResultScreen(
            result: _sampleResult(),
            photoBytes: _oneByOnePng,
            onInspectAnother: () {},
            onDone: () {},
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Potential non-compliance'), findsOneWidget);
    expect(find.text('संभावित उल्लंघन'), findsOneWidget);
    expect(find.text('Before'), findsOneWidget);
    expect(find.text('After'), findsOneWidget);
    expect(find.text('Price sticker over MRP'), findsOneWidget);
    expect(find.text('Close-up of the date strip'), findsOneWidget);
    expect(find.text('1 check passed'), findsOneWidget);
    expect(find.text('1 not applicable / advisory'), findsOneWidget);
    expect(
      find.text('Flags for officer review. Not legal advice. Rules v2.'),
      findsOneWidget,
    );
    expect(find.text('Inspect another pack'), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);
  });

  testWidgets('renders side by side on tablet width', (tester) async {
    tester.view.physicalSize = const Size(900, 700);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: ResultScreen(
            result: _sampleResult(),
            photoBytes: _oneByOnePng,
            onInspectAnother: () {},
            onDone: () {},
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    final beforeDx = tester.getTopLeft(find.text('Before')).dx;
    final afterDx = tester.getTopLeft(find.text('After')).dx;
    expect(afterDx, greaterThan(beforeDx));
  });
}
