import 'dart:async';
import 'dart:typed_data';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nirikshak/app/theme.dart';
import 'package:nirikshak/data/inspection_repository.dart';
import 'package:nirikshak/data/providers.dart';
import 'package:nirikshak/screens/gallery_screen.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

class _EmptyGalleryRepo implements InspectionRepository {
  final StreamController<InspectionEvent> _controller =
      StreamController<InspectionEvent>.broadcast();

  void dispose() {
    unawaited(_controller.close());
  }

  @override
  Future<Officer> me() => throw UnimplementedError();

  @override
  Future<List<Store>> list() async => const [];

  @override
  Future<UploadTicket> requestUpload(int storeId) => throw UnimplementedError();

  @override
  Future<void> uploadPhoto(UploadTicket ticket, Uint8List bytes) =>
      throw UnimplementedError();

  @override
  Future<Inspection> finalizeUpload(int inspectionId) =>
      throw UnimplementedError();

  @override
  Future<Inspection> extractPhotos(
    int storeId,
    List<Uint8List> images,
    List<PhotoSurface> surfaces,
    List<PhotoKind> kinds, {
    int? inspectionId,
    InspectionContext? context,
  }) => throw UnimplementedError();

  @override
  Future<InspectionResult> confirmAndEvaluate(
    int inspectionId,
    List<LabelField> confirmed,
    double? measuredNetQty, {
    InspectionContext? context,
  }) => throw UnimplementedError();

  @override
  Future<InspectionResult> get(int inspectionId) => throw UnimplementedError();

  @override
  Future<List<InspectionEvent>> gallery(
    int? storeId,
    Outcome? outcome,
    int limit,
    int offset,
  ) async => const [];

  @override
  Stream<InspectionEvent> liveFeed() => _controller.stream;

  @override
  Future<List<Store>> leaderboard(int limit) async => const [];

  @override
  Future<List<RepeatOffender>> repeatOffenders() async => const [];

  @override
  Future<RuleSet> activeRules() => throw UnimplementedError();

  @override
  Future<List<RuleSet>> ruleHistory() async => const [];

  @override
  Future<RuleSet> publishRules(
    String title,
    Map<String, String> paramsByCode,
    Map<String, bool> enabledByCode,
  ) => throw UnimplementedError();
}

void main() {
  testWidgets(
    'shows empty state and filter chips at 360dp x 1.3',
    (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final repo = _EmptyGalleryRepo();
      addTearDown(repo.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            repositoryProvider.overrideWithValue(repo),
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
            home: const Scaffold(body: GalleryScreen()),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('No inspections yet. Start from the Inspect tab.'),
        findsOneWidget,
      );
      expect(find.text('All'), findsOneWidget);
      expect(find.text('Passed'), findsOneWidget);
      expect(find.text('Potential non-compliance'), findsOneWidget);
    },
  );
}
