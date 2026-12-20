// Serverpod's Flutter packages still build on package:flutter/material.dart.
import 'package:flutter/foundation.dart' show kIsWeb;
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/theme.dart';
import 'dashboard_screen.dart';
import 'gallery_screen.dart';
import 'store_picker_screen.dart';

/// Main authenticated shell with officer header and bottom navigation.
class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    required this.officer,
    this.onSignOut,
  });

  final Officer officer;
  final Future<void> Function()? onSignOut;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  /// The web build is the projector dashboard, so it opens there.
  int _selectedIndex = kIsWeb ? 2 : 0;

  static const _destinations = [
    (Icons.storefront_outlined, Icons.storefront, 'Inspect'),
    (Icons.photo_library_outlined, Icons.photo_library, 'Gallery'),
    (Icons.space_dashboard_outlined, Icons.space_dashboard, 'Dashboard'),
  ];

  void _select(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final onSignOut = widget.onSignOut;
    final wide = MediaQuery.sizeOf(context).width >= 900;
    final pages = IndexedStack(
      index: _selectedIndex,
      children: [
        const StorePickerScreen(),
        const GalleryScreen(),
        DashboardScreen(
          district: widget.officer.district,
          isSupervisor: widget.officer.role == OfficerRole.supervisor,
        ),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Nirikshak'),
            Text(
              '${widget.officer.name} · ${widget.officer.district}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        actions: [
          if (onSignOut != null)
            IconButton(
              onPressed: onSignOut,
              tooltip: 'Sign out',
              icon: const Icon(Icons.logout, semanticLabel: 'Sign out'),
            ),
        ],
      ),
      body: wide
          ? Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _select,
                  labelType: NavigationRailLabelType.all,
                  backgroundColor: AppColors.surfaceCard,
                  indicatorColor: AppColors.brand50,
                  selectedIconTheme: const IconThemeData(
                    color: AppColors.brand700,
                  ),
                  destinations: [
                    for (final (icon, selected, label) in _destinations)
                      NavigationRailDestination(
                        icon: Icon(icon),
                        selectedIcon: Icon(selected),
                        label: Text(label),
                      ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: pages),
              ],
            )
          : pages,
      bottomNavigationBar: wide
          ? null
          : NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: _select,
              destinations: [
                for (final (icon, selected, label) in _destinations)
                  NavigationDestination(
                    icon: Icon(icon),
                    selectedIcon: Icon(selected),
                    label: label,
                  ),
              ],
            ),
    );
  }
}
