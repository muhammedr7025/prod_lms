import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/feedback.dart';
import '../providers/auth_providers.dart';
import '../widgets/auth_layout.dart';

/// 2-step verification for accounts that turned it on (`POST /api/2fa/verify`).
class TwoFactorScreen extends ConsumerStatefulWidget {
  const TwoFactorScreen({super.key});

  @override
  ConsumerState<TwoFactorScreen> createState() => _TwoFactorScreenState();
}

class _TwoFactorScreenState extends ConsumerState<TwoFactorScreen> {
  final _code = TextEditingController();
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    final code = _code.text.trim();
    if (code.length < 6) return setState(() => _error = 'Enter the 6-digit code from your authenticator app, or a backup code');
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(sessionControllerProvider.notifier).verifyTwoFactor(code);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      kicker: 'Security · 2-step verification',
      title: 'Enter your code',
      subtitle: 'Open your authenticator app and enter the 6-digit code for Exatech.',
      children: [
        TextField(
          controller: _code,
          autofocus: true,
          keyboardType: TextInputType.visiblePassword,
          autofillHints: const [AutofillHints.oneTimeCode],
          inputFormatters: [LengthLimitingTextInputFormatter(12)],
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20, letterSpacing: 6),
          onSubmitted: (_) => _verify(),
          decoration: const InputDecoration(labelText: 'Code'),
        ),
        if (_error != null) ...[const SizedBox(height: 10), IssueLine(_error!)],
        const SizedBox(height: 16),
        ExaButton.primary(label: 'Verify', loading: _busy, expand: true, onPressed: _verify),
        const SizedBox(height: 8),
        ExaButton(variant: ExaButtonVariant.ghost, label: 'Sign out', onPressed: _busy ? null : () => ref.read(sessionControllerProvider.notifier).signOut()),
      ],
    );
  }
}
