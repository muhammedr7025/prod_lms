import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';
import 'feedback.dart';
import 'typography.dart';

/// Window size classes used for layout decisions.
enum WindowSize { compact, medium, expanded }

extension WindowSizeX on BuildContext {
  WindowSize get windowSize {
    final w = MediaQuery.sizeOf(this).width;
    if (w >= ExaBreakpoints.wide) return WindowSize.expanded;
    if (w >= ExaBreakpoints.rail) return WindowSize.medium;
    return WindowSize.compact;
  }
}

/// A portal screen: pull-to-refresh, phone-width column centred on larger
/// screens, and an optional [aside] that becomes a second column on wide
/// windows (stacked below on phones).
class PortalPage extends StatelessWidget {
  const PortalPage({super.key, required this.children, this.aside = const [], this.onRefresh, this.gap = 12});

  final List<Widget> children;
  final List<Widget> aside;
  final Future<void> Function()? onRefresh;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final twoPane = aside.isNotEmpty && width >= ExaBreakpoints.wide;
        final maxContent = twoPane ? ExaBreakpoints.twoPaneMax : ExaBreakpoints.contentMax;
        final side = math.max(16.0, (width - maxContent) / 2);
        final padding = EdgeInsets.fromLTRB(side, 16, side, 24 + MediaQuery.paddingOf(context).bottom);

        final List<Widget> items;
        if (twoPane) {
          items = [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _Column(gap: gap, children: children)),
                const SizedBox(width: 24),
                Expanded(flex: 2, child: _Column(gap: gap, children: aside)),
              ],
            ),
          ];
        } else {
          items = [...children, ...aside];
        }

        final list = ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: padding,
          itemCount: items.length,
          separatorBuilder: (_, _) => SizedBox(height: gap),
          itemBuilder: (_, i) => items[i],
        );
        if (onRefresh == null) return list;
        return RefreshIndicator(onRefresh: onRefresh!, color: ExaColors.accent, child: list);
      },
    );
  }
}

class _Column extends StatelessWidget {
  const _Column({required this.children, required this.gap});
  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[if (i > 0) SizedBox(height: gap), children[i]],
        ],
      );
}

/// Kicker + 32 px heading (+ trailing action); skeletons while loading.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({super.key, required this.kicker, required this.title, this.action, this.titleKey});
  final String? kicker;
  final String? title;
  final Widget? action;
  final Key? titleKey;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (kicker != null) Kicker(kicker!) else const Skeleton(height: 12, width: 160),
              const SizedBox(height: 2),
              if (title != null)
                Semantics(header: true, child: Text(title!, key: titleKey, style: Theme.of(context).textTheme.headlineLarge))
              else
                const Padding(padding: EdgeInsets.only(top: 4), child: Skeleton(height: 32, width: 190)),
            ],
          ),
        ),
        if (action != null) ...[const SizedBox(width: 8), action!],
      ],
    );
  }
}

/// Renders an [AsyncValue]: data (kept during pull-to-refresh), error with
/// retry, or a skeleton. When a dependency changed (e.g. the parent picked
/// another child) the stale data is hidden, never shown under the new name.
class AsyncSection<T> extends StatelessWidget {
  const AsyncSection({
    super.key,
    required this.value,
    required this.what,
    required this.builder,
    this.onRetry,
    this.loading,
  });

  final AsyncValue<T> value;
  final String what;
  final Widget Function(T data) builder;
  final VoidCallback? onRetry;
  final Widget? loading;

  @override
  Widget build(BuildContext context) {
    if (value.hasValue && !value.isReloading) return builder(value.requireValue);
    if (value.hasError && !value.isLoading) return LoadError(what: what, error: value.error!, onRetry: onRetry);
    return loading ?? const SkeletonList();
  }
}

/// AppBar leading for screens opened over the shell (notifications, account):
/// back when there is somewhere to go back to, otherwise home (after a deep
/// link or a notification tap opened the screen directly).
class BackOrHomeButton extends StatelessWidget {
  const BackOrHomeButton({super.key});

  @override
  Widget build(BuildContext context) {
    if (Navigator.of(context).canPop()) return const BackButton();
    return IconButton(icon: const Icon(Icons.home_outlined), tooltip: 'Home', onPressed: () => GoRouter.of(context).go('/'));
  }
}
