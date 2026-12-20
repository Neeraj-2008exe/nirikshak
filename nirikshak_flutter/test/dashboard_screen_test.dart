// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nirikshak/app/theme.dart';
import 'package:nirikshak/data/fake_inspection_repository.dart';
import 'package:nirikshak/data/providers.dart';
import 'package:nirikshak/screens/dashboard_screen.dart';

Future<FakeInspectionRepository> _pump(
  WidgetTester tester,
  Size size, {
  double textScale = 1,
  bool supervisor = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final repo = FakeInspectionRepository(liveEventInterval: null);
  addTearDown(repo.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [repositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(
        theme: AppTheme.light,
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(textScale),
            ),
            child: Scaffold(
              body: DashboardScreen(district: 'Pune', isSupervisor: supervisor),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return repo;
}

void main() {
  testWidgets('projector layout shows KPIs, feed, leaderboard, offenders', (
    tester,
  ) async {
    await _pump(tester, const Size(1440, 900));

    expect(find.text('Command dashboard'), findsOneWidget);
    expect(find.text('Live feed'), findsOneWidget);
    expect(find.text('Store risk'), findsOneWidget);
    expect(find.text('Repeat offenders'), findsOneWidget);
    expect(find.text('Flag rate'), findsOneWidget);
    // Riskiest seeded store ranks first.
    expect(find.text('Mahalaxmi Provision, Hadapsar'), findsWidgets);
    expect(find.text('8909991000025'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('phone layout stacks panels without overflow at 360dp x 1.3', (
    tester,
  ) async {
    await _pump(tester, const Size(360, 800), textScale: 1.3);

    expect(find.text('Command dashboard'), findsOneWidget);
    expect(find.text('Store risk'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('inspector sees rules but no Publish button', (tester) async {
    await _pump(tester, const Size(1440, 900));
    expect(find.text('Rules'), findsOneWidget);
    expect(find.text('v1'), findsOneWidget);
    expect(find.textContaining('Publish v'), findsNothing);
  });

  testWidgets('supervisor publishes v2 with the demo changes', (tester) async {
    await _pump(tester, const Size(1440, 1600), supervisor: true);
    await tester.tap(find.text('Publish v2'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fill in the v2 demo changes'));
    await tester.pumpAndSettle();
    expect(find.text('कम से कम'), findsOneWidget);
    final publish = find.text('Publish v2').last;
    await tester.ensureVisible(publish);
    await tester.pumpAndSettle();
    await tester.tap(publish);
    await tester.pumpAndSettle(const Duration(seconds: 2));
    expect(find.text('v2'), findsOneWidget);
    expect(find.textContaining('Rules v2 published'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
