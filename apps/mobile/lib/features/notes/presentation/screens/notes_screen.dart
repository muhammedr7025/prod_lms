import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/async.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/exa_tag.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/typography.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../fees/domain/entities/fee_models.dart';
import '../../../fees/presentation/widgets/pay_sheet.dart';
import '../../domain/entities/notes.dart';
import '../providers/notes_providers.dart';

/// Student · Notes — grouped by module; fee-gated items are locked until the
/// instalment is paid (tap → pay sheet). Open = 5-minute signed link.
class NotesScreen extends ConsumerStatefulWidget {
  const NotesScreen({super.key});

  @override
  ConsumerState<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends ConsumerState<NotesScreen> {
  String? _opening;

  Future<void> _open(NoteItem n) async {
    if (ref.read(currentUserProvider)?.readOnly ?? false) return showToast(context, 'Read-only view — opening notes is disabled');
    setState(() => _opening = n.id);
    try {
      final r = await ref.read(notesRepositoryProvider).open(n.id);
      await ref.read(documentOpenerProvider).openUrl(r.url);
      if (mounted) showToast(context, r.watermarked ? 'Opened “${n.title}” · watermarked with your name · link valid 5 min' : 'Opened “${n.title}”');
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
      ref.invalidate(portalNotesProvider);
    } finally {
      if (mounted) setState(() => _opening = null);
    }
  }

  void _tap(NoteItem n, PayInfo? pay) {
    switch (n.status) {
      case NoteStatus.open:
        _open(n);
      case NoteStatus.locked:
        if (pay == null) {
          showToast(context, n.label);
        } else {
          showPaySheet(context, [pay]);
        }
      case NoteStatus.scheduled:
        showToast(context, '“${n.title}” · ${n.label.toLowerCase()}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final notes = ref.watch(portalNotesProvider);
    final data = notes.value;
    return PortalPage(
      onRefresh: () => settle(ref.refresh(portalNotesProvider.future)),
      children: [
        ScreenHeader(kicker: data?.kicker, title: 'Notes'),
        if (data?.lockedBanner != null)
          BlueprintCard(
            key: const Key('fee-gate-banner'),
            tone: CardTone.tint,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Expanded(child: Text(data!.lockedBanner!.text, style: const TextStyle(fontSize: 13))),
                const SizedBox(width: 10),
                ExaButton.primary(label: data.lockedBanner!.payLabel, onPressed: data.pay == null ? null : () => showPaySheet(context, [data.pay!])),
              ],
            ),
          ),
        AsyncSection<PortalNotes>(
          value: notes,
          what: 'notes',
          onRetry: () => ref.invalidate(portalNotesProvider),
          loading: const SkeletonList(count: 3, height: 150),
          builder: (d) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (d.groups.isEmpty) const EmptyCard('No notes have been shared with your batch yet.'),
              for (final g in d.groups)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: BlueprintCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(padding: const EdgeInsets.fromLTRB(12, 10, 12, 10), child: Kicker(g.module)),
                        for (final n in g.items)
                          _NoteRow(
                            note: n,
                            opening: _opening == n.id,
                            onTap: () => _tap(n, d.pay),
                          ),
                      ],
                    ),
                  ),
                ),
              const MetaText('Links are signed for 5 minutes · PDFs carry your name as a watermark', align: TextAlign.center),
            ],
          ),
        ),
      ],
    );
  }
}

class _NoteRow extends StatelessWidget {
  const _NoteRow({required this.note, required this.opening, required this.onTap});
  final NoteItem note;
  final bool opening;
  final VoidCallback onTap;

  static IconData _icon(String type) => switch (type) {
        'PDF' => Icons.description_outlined,
        'Slides' => Icons.slideshow_outlined,
        'Video' => Icons.play_circle_outline,
        'XLSX' => Icons.grid_on_outlined,
        'ZIP' => Icons.folder_zip_outlined,
        'Link' => Icons.link,
        _ => Icons.insert_drive_file_outlined,
      };

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: note.status == NoteStatus.scheduled ? 0.6 : 1,
      child: Semantics(
        button: true,
        label: '${note.title}, ${note.meta}, ${note.label}',
        excludeSemantics: true,
        child: InkWell(
          key: Key('note-${note.id}'),
          onTap: opening ? null : onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 52),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: const BoxDecoration(border: Border(top: BorderSide(color: ExaColors.divider))),
            child: Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(border: Border.all(color: ExaColors.divider)),
                  child: Icon(_icon(note.type), size: 15, color: ExaColors.neutral700),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text(note.title, style: const TextStyle(fontSize: 14)), Text(note.meta, style: const TextStyle(fontSize: 11, color: ExaColors.neutral600))],
                  ),
                ),
                const SizedBox(width: 8),
                if (note.status == NoteStatus.locked) const Padding(padding: EdgeInsets.only(right: 4), child: Icon(Icons.lock_outline, size: 14)),
                ExaTag(opening ? 'Opening…' : note.label, variant: note.tagVariant),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
