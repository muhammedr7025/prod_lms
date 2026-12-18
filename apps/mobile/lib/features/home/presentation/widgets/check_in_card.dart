import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/typography.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../providers/home_providers.dart';

/// QR self check-in: type the teacher's rotating code. (Camera scanning is a
/// follow-up — it needs a scanner plugin and camera permission strings.)
class CheckInCard extends ConsumerStatefulWidget {
  const CheckInCard({super.key});

  @override
  ConsumerState<CheckInCard> createState() => _CheckInCardState();
}

class _CheckInCardState extends ConsumerState<CheckInCard> {
  final _code = TextEditingController();
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final v = _code.text.trim();
    if (v.length < 4) return setState(() => _error = 'Enter the code your teacher shows');
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final r = await ref.read(homeRepositoryProvider).checkIn(v);
      if (!mounted) return;
      _code.clear();
      showToast(context, r.message);
      ref.invalidate(portalHomeProvider);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final readOnly = ref.watch(currentUserProvider)?.readOnly ?? false;
    return BlueprintCard(
      key: const Key('checkin-card'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Kicker('Check in to class'),
          const Text('Enter the code your teacher shows. Codes rotate every 5 minutes.', style: TextStyle(fontSize: 13)),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: _code,
                  enabled: !readOnly && !_busy,
                  textCapitalization: TextCapitalization.characters,
                  autocorrect: false,
                  inputFormatters: [_UpperCase()],
                  style: const TextStyle(fontFamily: ExaFonts.mono, fontFamilyFallback: ExaFonts.monoFallback),
                  onSubmitted: (_) => _submit(),
                  decoration: const InputDecoration(hintText: 'EXA-XXXX-XX', labelText: 'Check-in code'),
                ),
              ),
              const SizedBox(width: 8),
              ExaButton.primary(label: 'Check in', loading: _busy, onPressed: readOnly ? null : _submit),
            ],
          ),
          if (_error != null) ...[const SizedBox(height: 8), IssueLine(_error!)],
          if (readOnly) const Padding(padding: EdgeInsets.only(top: 6), child: MetaText('Read-only view — check-in is disabled.')),
        ],
      ),
    );
  }
}

class _UpperCase extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) => newValue.copyWith(text: newValue.text.toUpperCase());
}
