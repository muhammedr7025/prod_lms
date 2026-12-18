import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/tokens.dart';
import '../../../../core/widgets/layout.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../children/presentation/providers/children_providers.dart';
import '../widgets/portal_app_bar.dart';
import '../widgets/portal_bottom_nav.dart';
import '../widgets/portal_destinations.dart';

/// Adaptive portal scaffold around a `StatefulShellRoute`: bottom navigation
/// on phones, a navigation rail from 600 dp (extended from 1000 dp). Each
/// destination keeps its own navigation stack and scroll position.
class PortalShell extends ConsumerWidget {
  const PortalShell({super.key, required this.navigationShell, required this.destinations, this.childParam});

  final StatefulNavigationShell navigationShell;
  final List<PortalDestination> destinations;

  /// `?child=<studentId>` from a parent link: selects that child.
  final String? childParam;

  void _select(int index) => navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    if (user == null) return const Scaffold(body: SizedBox.shrink());
    final linked = childParam;
    if (user.isParent && linked != null && ref.read(selectedChildProvider).value != linked) {
      WidgetsBinding.instance.addPostFrameCallback((_) => ref.read(selectedChildProvider.notifier).select(linked));
    }
    final size = context.windowSize;
    final body = Column(
      children: [
        ReadOnlyBanner(user: user),
        Expanded(child: navigationShell),
      ],
    );

    return Scaffold(
      appBar: PortalAppBar(user: user),
      body: size == WindowSize.compact
          ? body
          : SafeArea(
              top: false,
              bottom: false,
              right: false,
              child: Row(
                children: [
                  NavigationRail(
                    selectedIndex: navigationShell.currentIndex,
                    onDestinationSelected: _select,
                    extended: size == WindowSize.expanded,
                    minExtendedWidth: 200,
                    labelType: size == WindowSize.expanded ? NavigationRailLabelType.none : NavigationRailLabelType.all,
                    destinations: [
                      for (final d in destinations)
                        NavigationRailDestination(icon: Icon(d.icon), selectedIcon: Icon(d.selectedIcon), label: Text(d.label)),
                    ],
                  ),
                  const VerticalDivider(width: 1, thickness: 1, color: ExaColors.divider),
                  Expanded(child: body),
                ],
              ),
            ),
      bottomNavigationBar: size == WindowSize.compact
          ? PortalBottomNav(destinations: destinations, currentIndex: navigationShell.currentIndex, onSelect: _select)
          : null,
    );
  }
}
