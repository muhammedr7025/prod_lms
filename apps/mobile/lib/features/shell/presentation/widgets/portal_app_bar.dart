import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/widgets/typography.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../notifications/presentation/providers/notifications_providers.dart';

/// Top bar: brand, notifications bell (unread badge) and the account menu.
class PortalAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const PortalAppBar({super.key, required this.user});
  final AppUser user;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppBar(
      titleSpacing: 16,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 22, height: 22, color: ExaColors.accent, alignment: Alignment.center, child: const Text('E', style: TextStyle(color: Colors.white, fontFamily: ExaFonts.heading, fontWeight: FontWeight.w700, fontSize: 15))),
          const SizedBox(width: 8),
          Flexible(child: Text(user.institutionName, overflow: TextOverflow.ellipsis)),
        ],
      ),
      actions: [
        const _Bell(),
        _AccountMenu(user: user),
        const SizedBox(width: 4),
      ],
    );
  }
}

class _Bell extends ConsumerWidget {
  const _Bell();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(notificationsProvider.select((v) => v.value?.unread ?? 0));
    return IconButton(
      tooltip: unread > 0 ? 'Notifications, $unread unread' : 'Notifications',
      onPressed: () => context.push(Routes.notifications),
      icon: Badge(
        isLabelVisible: unread > 0,
        backgroundColor: ExaColors.ink,
        label: Text(unread > 99 ? '99+' : '$unread'),
        child: const Icon(Icons.notifications_none_outlined),
      ),
    );
  }
}

enum _AccountAction { password, signOut }

class _AccountMenu extends ConsumerWidget {
  const _AccountMenu({required this.user});
  final AppUser user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<_AccountAction>(
      tooltip: 'Account',
      position: PopupMenuPosition.under,
      shape: const RoundedRectangleBorder(side: BorderSide(color: ExaColors.divider)),
      onSelected: (a) async {
        switch (a) {
          case _AccountAction.password:
            await context.push(Routes.changePassword);
          case _AccountAction.signOut:
            final ok = await showDialog<bool>(
              context: context,
              builder: (c) => AlertDialog(
                title: const Text('Sign out?'),
                content: const Text('You will need your password or a code to sign in again.'),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
                  FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Sign out')),
                ],
              ),
            );
            if (ok == true) await ref.read(sessionControllerProvider.notifier).signOut();
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem<_AccountAction>(
          enabled: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(user.name, style: const TextStyle(fontWeight: FontWeight.w600, color: ExaColors.ink)),
              MetaText('${user.roleLabel} · ${user.scopeLabel}'),
            ],
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(value: _AccountAction.password, enabled: !user.readOnly, child: const Text('Change password')),
        const PopupMenuItem(value: _AccountAction.signOut, child: Text('Sign out')),
      ],
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          color: ExaColors.accent200,
          child: Text(user.initials, style: const TextStyle(fontFamily: ExaFonts.heading, fontWeight: FontWeight.w600, color: ExaColors.accent900)),
        ),
      ),
    );
  }
}

/// "Viewing as … (read-only)" strip for Super Admin impersonation.
class ReadOnlyBanner extends StatelessWidget {
  const ReadOnlyBanner({super.key, required this.user});
  final AppUser user;

  @override
  Widget build(BuildContext context) {
    if (!user.readOnly) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      color: ExaColors.ink,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        user.impersonatedBy == null ? 'Read-only view' : 'Viewing as ${user.name} · ${user.impersonatedBy} · read-only',
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}
