// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../app/motion.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../data/providers.dart';
import '../widgets/error_state_view.dart';
import '../widgets/store_list_skeleton.dart';
import '../widgets/store_list_tile.dart';
import 'inspection_flow_screen.dart';

/// First screen on the Inspect tab: searchable district store picker.
class StorePickerScreen extends ConsumerStatefulWidget {
  const StorePickerScreen({super.key, this.onStoreSelected});

  /// Optional override callback used by tests; defaults to pushing Capture.
  final void Function(Store store)? onStoreSelected;

  @override
  ConsumerState<StorePickerScreen> createState() => _StorePickerScreenState();
}

class _StorePickerScreenState extends ConsumerState<StorePickerScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    ref.read(storeSearchQueryProvider.notifier).update(value);
  }

  void _clearSearch() {
    _searchController.clear();
    ref.read(storeSearchQueryProvider.notifier).clear();
  }

  void _openStore(Store store) {
    final override = widget.onStoreSelected;
    if (override != null) {
      override(store);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => InspectionFlowScreen(store: store),
      ),
    );
  }

  Future<void> _refresh() async {
    ref.invalidate(storesProvider);
    await ref.read(storesProvider.future);
  }

  @override
  Widget build(BuildContext context) {
    final storesAsync = ref.watch(filteredStoresProvider);
    final query = ref.watch(storeSearchQueryProvider);
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: TextField(
            controller: _searchController,
            onChanged: _onSearchChanged,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search stores',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: query.isEmpty
                  ? null
                  : IconButton(
                      onPressed: _clearSearch,
                      tooltip: 'Clear search',
                      icon: const Icon(
                        Icons.close,
                        semanticLabel: 'Clear search',
                      ),
                    ),
            ),
          ),
        ),
        Expanded(
          child: storesAsync.when(
            loading: () => const StoreListSkeleton(),
            error: (error, _) => ErrorStateView(
              title: 'Could not load stores',
              message: '$error',
              onRetry: () => ref.invalidate(storesProvider),
            ),
            data: (stores) {
              if (stores.isEmpty) {
                return RefreshIndicator(
                  onRefresh: _refresh,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(24),
                    children: [
                      const SizedBox(height: 48),
                      Icon(
                        Icons.storefront_outlined,
                        size: 48,
                        color: colors.onSurfaceVariant,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        query.trim().isEmpty
                            ? 'No stores in your district yet.'
                            : 'No stores match "${query.trim()}".',
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: _refresh,
                child: ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: stores.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final store = stores[index];
                    return Reveal(
                      index: index,
                      child: StoreListTile(
                        store: store,
                        onTap: () => _openStore(store),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
