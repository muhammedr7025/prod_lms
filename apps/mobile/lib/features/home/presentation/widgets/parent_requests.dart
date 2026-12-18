import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/ist.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/typography.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../domain/entities/portal_home.dart';
import '../../domain/home_repository.dart';
import '../providers/home_providers.dart';

/// Bottom sheet scaffold for the parent request forms.
Future<void> _sheet(BuildContext context, Widget child) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 560),
      builder: (c) => Padding(
        padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(c).bottom),
        child: SingleChildScrollView(child: child),
      ),
    );

Future<void> showMessageTeacherSheet(BuildContext context, PortalHome home) => _sheet(context, _MessageForm(home: home));

Future<void> showPtmSheet(BuildContext context, PortalHome home) => _sheet(context, _PtmForm(home: home));

class _MessageForm extends ConsumerStatefulWidget {
  const _MessageForm({required this.home});
  final PortalHome home;

  @override
  ConsumerState<_MessageForm> createState() => _MessageFormState();
}

class _MessageFormState extends ConsumerState<_MessageForm> {
  final _body = TextEditingController();
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _body.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final r = await ref.read(homeRepositoryProvider).messageTeacher(studentId: widget.home.student.studentId, body: _body.text);
      if (!mounted) return;
      Navigator.of(context).pop();
      showToast(context, r.note);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.fields['body'] ?? e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final h = widget.home;
    final readOnly = ref.watch(currentUserProvider)?.readOnly ?? false;
    final teachers = h.contact.teacherNames.isEmpty ? 'the class teacher' : h.contact.teacherNames.join(', ');
    final length = _body.text.trim().length;
    final short = length < 10;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Kicker('${h.student.firstName} · ${h.student.batchCode}'),
        Text('Message class teacher', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 14),
        TextField(
          controller: _body,
          autofocus: true,
          minLines: 4,
          maxLines: 8,
          maxLength: 1000,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(labelText: 'To $teachers', hintText: 'How is ${h.student.firstName} doing this week?', errorText: _error),
        ),
        MetaText('Messages are moderated and delivered during staff hours (${h.contact.staffHours}). ${short ? 'Write at least a sentence to send.' : '$length / 1000'}'),
        if (readOnly) const Padding(padding: EdgeInsets.only(top: 8), child: IssueLine('You are viewing as this user (read-only) — messages cannot be sent')),
        const SizedBox(height: 14),
        ExaButton.primary(label: 'Send message', loading: _busy, expand: true, onPressed: short || readOnly ? null : _send),
      ],
    );
  }
}

class _PtmForm extends ConsumerStatefulWidget {
  const _PtmForm({required this.home});
  final PortalHome home;

  @override
  ConsumerState<_PtmForm> createState() => _PtmFormState();
}

class _PtmFormState extends ConsumerState<_PtmForm> {
  late String _date = Ist.addDays(Ist.today(), 1);
  var _part = PtmPart.morning;
  final _note = TextEditingController();
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final first = Ist.parseDate(Ist.addDays(Ist.today(), 1));
    final picked = await showDatePicker(
      context: context,
      initialDate: Ist.parseDate(_date),
      firstDate: first,
      lastDate: Ist.parseDate(Ist.addDays(Ist.today(), 60)),
    );
    if (picked != null) setState(() => _date = Ist.toDate(picked));
  }

  Future<void> _submit() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final r = await ref.read(homeRepositoryProvider).requestPtm(studentId: widget.home.student.studentId, date: _date, part: _part, note: _note.text);
      if (!mounted) return;
      Navigator.of(context).pop();
      showToast(context, r.note);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final h = widget.home;
    final readOnly = ref.watch(currentUserProvider)?.readOnly ?? false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Kicker('${h.student.firstName} · ${h.student.batchCode}'),
        Text('Request PTM slot', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 14),
        InkWell(
          onTap: _pickDate,
          child: InputDecorator(
            decoration: const InputDecoration(labelText: 'Preferred date', suffixIcon: Icon(Icons.calendar_today_outlined)),
            child: Text(Ist.formatDayMonth(_date)),
          ),
        ),
        const SizedBox(height: 12),
        const Text('Part of day', style: TextStyle(fontSize: 12, color: ExaColors.neutral700)),
        const SizedBox(height: 4),
        Row(
          children: [
            for (final p in PtmPart.values)
              Expanded(
                child: Semantics(
                  selected: p == _part,
                  button: true,
                  child: InkWell(
                    onTap: () => setState(() => _part = p),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 52),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: p == _part ? ExaColors.accent : null, border: Border.all(color: ExaColors.divider)),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(p.label, style: TextStyle(fontSize: 13, color: p == _part ? Colors.white : ExaColors.ink)),
                          Text(p.hours, style: TextStyle(fontSize: 12, color: p == _part ? Colors.white : ExaColors.neutral600)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _note,
          minLines: 2,
          maxLines: 4,
          maxLength: 500,
          decoration: const InputDecoration(labelText: 'Note for the teacher (optional)', hintText: 'What would you like to discuss?'),
        ),
        MetaText('${h.contact.teacherNames.isEmpty ? 'The class teacher' : h.contact.teacherNames.join(', ')} and the branch office are notified; the teacher confirms the exact time.'),
        if (_error != null) ...[const SizedBox(height: 8), IssueLine(_error!)],
        if (readOnly) const Padding(padding: EdgeInsets.only(top: 8), child: IssueLine('You are viewing as this user (read-only) — requests cannot be sent')),
        const SizedBox(height: 14),
        ExaButton.primary(label: 'Request slot', loading: _busy, expand: true, onPressed: readOnly ? null : _submit),
      ],
    );
  }
}
