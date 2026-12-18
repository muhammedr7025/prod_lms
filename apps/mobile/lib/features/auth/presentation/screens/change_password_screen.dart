import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/typography.dart';
import '../providers/auth_providers.dart';
import '../widgets/auth_layout.dart';

/// Choose a new password. [forced]: an administrator set a temporary one, so
/// the API refuses everything else (`PASSWORD_CHANGE_REQUIRED`) until this is done.
class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key, required this.forced});
  final bool forced;

  @override
  ConsumerState<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _current = TextEditingController();
  final _fresh = TextEditingController();
  final _again = TextEditingController();
  var _busy = false;
  String? _error;

  @override
  void dispose() {
    _current.dispose();
    _fresh.dispose();
    _again.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    if (_current.text.isEmpty) return setState(() => _error = widget.forced ? 'Enter the temporary password you were given' : 'Enter your current password');
    if (_fresh.text != _again.text) return setState(() => _error = 'The two new passwords are not the same');
    setState(() => _busy = true);
    try {
      await ref.read(sessionControllerProvider.notifier).changePassword(_current.text, _fresh.text);
      if (!mounted) return;
      showToast(context, 'Password changed');
      if (!widget.forced && context.canPop()) context.pop();
    } on ApiException catch (e) {
      if (mounted) {
        setState(() => _error = widget.forced && e.fields.containsKey('current') ? 'That is not the temporary password' : e.message);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final forced = widget.forced;
    return AuthLayout(
      appBar: forced ? null : AppBar(leading: const BackOrHomeButton(), title: const Text('Security')),
      kicker: 'Security · password',
      title: forced ? 'Choose your own password' : 'Change password',
      subtitle: forced
          ? 'You signed in with a temporary password. Choose a new one to continue — it replaces the temporary one.'
          : 'Pick a password only you know.',
      children: [
        TextField(
          controller: _current,
          obscureText: true,
          autofocus: true,
          autofillHints: const [AutofillHints.password],
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(labelText: forced ? 'Temporary password' : 'Current password'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _fresh,
          obscureText: true,
          autofillHints: const [AutofillHints.newPassword],
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(labelText: 'New password'),
        ),
        const Padding(
          padding: EdgeInsets.only(top: 4),
          child: MetaText('At least 10 characters, with letters and numbers. Do not use the institute name.'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _again,
          obscureText: true,
          autofillHints: const [AutofillHints.newPassword],
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _submit(),
          decoration: const InputDecoration(labelText: 'New password again'),
        ),
        if (_error != null) ...[const SizedBox(height: 10), IssueLine(_error!)],
        const SizedBox(height: 16),
        ExaButton.primary(label: 'Save new password', loading: _busy, expand: true, onPressed: _submit),
        if (forced) ...[
          const SizedBox(height: 8),
          ExaButton(
            variant: ExaButtonVariant.ghost,
            label: 'Sign out',
            onPressed: _busy ? null : () => ref.read(sessionControllerProvider.notifier).signOut(),
          ),
        ],
      ],
    );
  }
}
