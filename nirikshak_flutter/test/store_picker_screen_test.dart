// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nirikshak/app/theme.dart';
import 'package:nirikshak/data/fake_inspection_repository.dart';
import 'package:nirikshak/data/providers.dart';
import 'package:nirikshak/screens/store_picker_screen.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

void main() {
  testWidgets(
    'renders fake Pune stores including Sharma Kirana Stores at 360dp x 1.3',
    (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final fakeRepo = FakeInspectionRepository(
        uploadDelay: Duration.zero,
        finalizeDelay: Duration.zero,
        evaluateDelay: Duration.zero,
        fetchDelay: Duration.zero,
      );
      addTearDown(fakeRepo.dispose);

      Store? selected;

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            repositoryProvider.overrideWithValue(fakeRepo),
          ],
          child: MaterialApp(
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
              body: StorePickerScreen(
                onStoreSelected: (store) => selected = store,
              ),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Search directly for Sharma Kirana Stores (6th item in alphabetical list).
      await tester.enterText(find.byType(TextField), 'Sharma');
      await tester.pumpAndSettle();

      expect(find.textContaining('Sharma Kirana Stores'), findsOneWidget);
      await tester.tap(find.textContaining('Sharma Kirana Stores'));
      await tester.pumpAndSettle();

      expect(selected?.name, 'Sharma Kirana Stores, Kothrud');
    },
  );
}
