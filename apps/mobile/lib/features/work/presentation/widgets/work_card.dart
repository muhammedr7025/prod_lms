import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/exa_tag.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/typography.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../domain/entities/work.dart';
import '../providers/work_providers.dart';

/// One assignment: status, submission + feedback, and (when allowed) attach a
/// file and/or write an answer, then submit.
class WorkCard extends ConsumerStatefulWidget {
  const WorkCard({super.key, required this.item});
  final WorkItem item;

  @override
  ConsumerState<WorkCard> createState() => _WorkCardState();
}

class _WorkCardState extends ConsumerState<WorkCard> {
  final _text = TextEditingController();
  var _writing = false;
  var _uploading = false;
  var _submitting = false;
  UploadedFile? _file;
  String? _error;

  static const _allowed = ['pdf', 'zip', 'png', 'jpg', 'jpeg', 'docx', 'xlsx', 'pptx', 'txt'];

  /// Matches the API's upload limit (`MAX_UPLOAD_BYTES`); the whole file is read into memory, so phones may struggle well before it.
  static const _maxBytes = 200 * 1024 * 1024;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    setState(() => _error = null);
    final f = await FilePicker.pickFile(type: FileType.custom, allowedExtensions: _allowed);
    if (f == null) return;
    setState(() => _uploading = true);
    try {
      final size = f.lengthSync() ?? await f.length();
      if (size != null && size > _maxBytes) throw const ApiException(code: 'TOO_LARGE', message: 'That file is over 200 MB — attach a smaller one or share a link');
      final bytes = await f.readAsBytes();
      final up = await ref.read(workRepositoryProvider).upload(bytes: bytes, filename: f.name);
      if (mounted) setState(() => _file = up);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _submit() async {
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      await ref.read(workRepositoryProvider).submit(widget.item.id, text: _text.text, fileId: _file?.id);
      if (!mounted) return;
      showToast(context, widget.item.submission == null ? 'Submitted' : 'Resubmitted');
      setState(() {
        _file = null;
        _writing = false;
        _text.clear();
      });
      ref.invalidate(portalWorkProvider);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.fields['text'] ?? e.message);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = widget.item;
    final readOnly = ref.watch(currentUserProvider)?.readOnly ?? false;
    final ready = _file != null || _text.text.trim().isNotEmpty;
    final resubmit = w.submission != null;
    final sub = w.submission;

    return BlueprintCard(
      key: Key('work-${w.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [Expanded(child: Kicker(w.batchCode)), ExaTag(w.statusLabel, variant: w.tagVariant)]),
          const SizedBox(height: 2),
          CardTitle(w.title),
          MetaText(w.dueLabel),
          if (w.instructions != null) Padding(padding: const EdgeInsets.only(top: 4), child: Text(w.instructions!, style: const TextStyle(fontSize: 13, color: ExaColors.neutral700))),
          if (sub != null) ...[
            const SizedBox(height: 8),
            const Divider(),
            const SizedBox(height: 6),
            Text(sub.line, style: const TextStyle(fontSize: 13, color: ExaColors.neutral700)),
            if (sub.fileName != null)
              Row(children: [const Icon(Icons.insert_drive_file_outlined, size: 14), const SizedBox(width: 4), Expanded(child: MetaText(sub.fileName!, color: ExaColors.ink))]),
            if (sub.text != null) MetaText(sub.text!, maxLines: 3),
            if (sub.feedback != null)
              Container(
                margin: const EdgeInsets.only(top: 6),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                color: ExaColors.accent100,
                child: Text.rich(TextSpan(children: [
                  const TextSpan(text: 'FEEDBACK · ', style: TextStyle(fontSize: 10, letterSpacing: 1, color: ExaColors.accent800)),
                  TextSpan(text: sub.feedback, style: const TextStyle(fontSize: 13)),
                ])),
              ),
          ],
          if (w.canSubmit && !readOnly) ...[
            const SizedBox(height: 10),
            if (_file != null)
              Container(
                padding: const EdgeInsets.only(left: 10),
                decoration: BoxDecoration(border: Border.all(color: ExaColors.divider)),
                child: Row(
                  children: [
                    const Icon(Icons.insert_drive_file_outlined, size: 16),
                    const SizedBox(width: 6),
                    Expanded(child: Text(_file!.filename, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13))),
                    if (_file!.size != null) MetaText('${(_file!.size! / 1024).ceil()} KB'),
                    TextButton(onPressed: () => setState(() => _file = null), child: const Text('Remove')),
                  ],
                ),
              ),
            if (_writing) ...[
              const SizedBox(height: 8),
              TextField(
                controller: _text,
                minLines: 3,
                maxLines: 8,
                maxLength: 4000,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(labelText: 'Your answer or a link', hintText: 'Write your answer, or paste a link to your work'),
              ),
            ],
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: ExaButton(label: _file == null ? 'Attach file' : 'Replace file', loading: _uploading, onPressed: _submitting ? null : _pick)),
                const SizedBox(width: 8),
                Expanded(
                  child: ExaButton.primary(
                    label: resubmit ? 'Resubmit' : 'Submit',
                    loading: _submitting,
                    onPressed: !ready || _uploading ? null : _submit,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: MetaText(
                    ready
                        ? (w.status == WorkStatus.late ? 'Late — the penalty applies when graded' : resubmit ? 'Replaces your earlier submission until it is graded' : 'Ready to submit')
                        : 'Attach a file or write your answer to submit',
                  ),
                ),
                if (!_writing) TextButton(onPressed: () => setState(() => _writing = true), child: const Text('Write an answer')),
              ],
            ),
          ],
          if (w.blockedReason != null) Padding(padding: const EdgeInsets.only(top: 6), child: IssueLine(w.blockedReason!)),
          if (w.canSubmit && readOnly) const MetaText('Read-only view — submitting is disabled.'),
          if (_error != null) Padding(padding: const EdgeInsets.only(top: 6), child: IssueLine(_error!)),
        ],
      ),
    );
  }
}
