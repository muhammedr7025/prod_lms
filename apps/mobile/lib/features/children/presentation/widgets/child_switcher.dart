import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/tokens.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/feedback.dart';
import '../../domain/entities/portal_child.dart';
import '../providers/children_providers.dart';

/// Parent child switcher: one card per child (initials, first name, batch);
/// the selected one has an accent border. Hidden with a single child.
class ChildSwitcher extends ConsumerWidget {
  const ChildSwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kids = ref.watch(portalChildrenProvider);
    final active = ref.watch(activeStudentIdProvider).value;
    if (kids.hasError && !kids.hasValue) {
      return LoadError(what: 'your children', error: kids.error!, onRetry: () => ref.invalidate(portalChildrenProvider));
    }
    final items = kids.value;
    if (items == null) return const Skeleton(height: 52);
    if (items.length < 2) return const SizedBox.shrink();
    return Semantics(
      label: 'Child',
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(
              child: _Chip(
                child: items[i],
                selected: items[i].studentId == active,
                onTap: () => ref.read(selectedChildProvider.notifier).select(items[i].studentId),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.child, required this.selected, required this.onTap});
  final PortalChild child;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      button: true,
      label: '${child.firstName}, ${child.batchCode}',
      excludeSemantics: true,
      child: BlueprintCard(
        key: Key('child-${child.studentId}'),
        tone: selected ? CardTone.accent : CardTone.line,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 32),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                alignment: Alignment.center,
                color: ExaColors.accent200,
                child: Text(child.initials, style: const TextStyle(fontFamily: ExaFonts.heading, fontWeight: FontWeight.w600, color: ExaColors.accent900)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(child.firstName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                    Text(child.batchCode, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, color: ExaColors.neutral600)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
