import 'dart:convert';
import 'dart:typed_data';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nirikshak/app/theme.dart';
import 'package:nirikshak/data/inspection_flow_state.dart';
import 'package:nirikshak/screens/confirm_screen.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

final Uint8List _oneByOnePng = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
);

void main() {
  testWidgets(
    'editing a field on ConfirmScreen marks it Verified by you',
    (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      var fields = normalizeLabelFields([
        LabelField(
          key: 'mrp',
          status: FieldStatus.found,
          value: '₹40.00',
          confidence: 0.72,
          evidence: 'MRP ₹40.00',
          source: 'sticker',
          officerVerified: false,
        ),
      ]);

      final inspection = Inspection(
        id: 10,
        officerId: 1,
        storeId: 6,
        imagePath: 'fake/10.jpg',
        status: InspectionStatus.extracted,
        imageUsable: true,
        createdAt: DateTime.utc(2026, 12, 19),
      );

      await tester.pumpWidget(
        StatefulBuilder(
          builder: (context, setState) {
            return MaterialApp(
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
                body: ConfirmScreen(
                  inspection: inspection,
                  fields: fields,
                  stickers: [
                    StickerObs(
                      coversField: 'mrp',
                      stickerText: 'MRP ₹55.00',
                      stickerMrp: '55.00',
                      underlyingMrp: '40.00',
                      originalVisible: true,
                    ),
                  ],
                  photoBytes: _oneByOnePng,
                  extractionFailed: false,
                  measuredNetQty: 200,
                  onFieldUpdated: (updated) {
                    setState(() {
                      fields = [
                        for (final f in fields)
                          if (f.key == updated.key) updated else f,
                      ];
                    });
                  },
                  onMeasuredQtyChanged: (_) {},
                  onConfirmAndCheck: () {},
                ),
              ),
            );
          },
        ),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('Price sticker found: ₹55.00 over ₹40.00'),
        findsOneWidget,
      );
      expect(find.text('Verified by you'), findsNothing);

      await tester.scrollUntilVisible(
        find.text('MRP (₹)'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('MRP (₹)'));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextField, 'Value read from label'),
        '₹55.00',
      );
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Verified by you'), findsOneWidget);
      expect(find.text('₹55.00'), findsOneWidget);

      final updatedMrp = fields.firstWhere((f) => f.key == 'mrp');
      expect(updatedMrp.officerVerified, isTrue);
      expect(updatedMrp.confidence, 1.0);
    },
  );
}
