import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import 'fake_inspection_repository.dart';
import 'inspection_repository.dart';
import 'serverpod_inspection_repository.dart';

/// Compile-time switch: `--dart-define=FAKE_BACKEND=true`.
const bool kUseFakeBackend = bool.fromEnvironment('FAKE_BACKEND');

/// Exposes whether the app is running against the fake backend.
final useFakeBackendProvider = Provider<bool>((ref) => kUseFakeBackend);

/// Provides the active [InspectionRepository].
final repositoryProvider = Provider<InspectionRepository>((ref) {
  final useFake = ref.watch(useFakeBackendProvider);
  if (useFake) {
    final fake = FakeInspectionRepository();
    ref.onDispose(fake.dispose);
    return fake;
  }
  return ServerpodInspectionRepository();
});

/// Loads the signed-in officer profile via `officer.me`.
final officerProvider = FutureProvider.autoDispose<Officer>((ref) {
  return ref.watch(repositoryProvider).me();
});

/// Loads stores in the officer's district via `store.list`.
final storesProvider = FutureProvider<List<Store>>((ref) {
  return ref.watch(repositoryProvider).list();
});

/// Manages the search query entered on the store picker.
class StoreSearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void update(String query) {
    state = query;
  }

  void clear() {
    state = '';
  }
}

/// Current store picker search string.
final storeSearchQueryProvider =
    NotifierProvider<StoreSearchQueryNotifier, String>(
      StoreSearchQueryNotifier.new,
    );

/// Stores filtered by [storeSearchQueryProvider].
final filteredStoresProvider = Provider<AsyncValue<List<Store>>>((ref) {
  final storesAsync = ref.watch(storesProvider);
  final query = ref.watch(storeSearchQueryProvider).trim().toLowerCase();

  return storesAsync.whenData((stores) {
    if (query.isEmpty) {
      return stores;
    }
    return stores.where((store) {
      return store.name.toLowerCase().contains(query) ||
          store.address.toLowerCase().contains(query);
    }).toList();
  });
});
