import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/links.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/async.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_tag.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/typography.dart';
import '../../../children/presentation/widgets/child_switcher.dart';
import '../../domain/entities/alerts.dart';
import '../providers/alerts_providers.dart';

/// Parent · Alerts — for every child; absence & overdue in ink; channel rules.
class AlertsScreen extends ConsumerWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alerts = ref.watch(portalAlertsProvider);
    return PortalPage(
      onRefresh: () => settle(ref.refresh(portalAlertsProvider.future)),
      children: [
        const ChildSwitcher(),
        ScreenHeader(kicker: alerts.value?.kicker, title: 'Alerts'),
        AsyncSection<PortalAlerts>(
          value: alerts,
          what: 'alerts',
          onRetry: () => ref.invalidate(portalAlertsProvider),
          builder: (d) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (d.items.isEmpty) const EmptyCard('No alerts yet — absences, dues, payments and marks appear here.'),
              for (final a in d.items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: BlueprintCard(
                    key: Key('alert-${a.id}'),
                    tone: a.attention ? CardTone.ink : CardTone.white,
                    onTap: a.link == null ? null : () => openPortalLink(context, a.link),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(children: [ExaTag(a.kind, variant: a.tagVariant), const Spacer(), MetaText(a.when)]),
                        const SizedBox(height: 4),
                        Text(a.title, style: const TextStyle(fontWeight: FontWeight.w500)),
                        Text(a.body, style: const TextStyle(fontSize: 13, color: ExaColors.neutral700)),
                      ],
                    ),
                  ),
                ),
              BlueprintCard(
                tone: CardTone.line,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const CardTitle('Channels'),
                    const SizedBox(height: 6),
                    for (final c in d.channels)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(children: [Expanded(child: Text(c.label, style: const TextStyle(fontSize: 13))), ExaTag(c.value, variant: c.tagVariant)]),
                      ),
                    const MetaText('Change channels in the web portal (Account · Notifications).'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
