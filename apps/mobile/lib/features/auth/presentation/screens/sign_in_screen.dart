import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/phone.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/typography.dart';
import '../../domain/entities/app_user.dart';
import '../providers/auth_providers.dart';
import '../providers/session_state.dart';
import '../widgets/auth_layout.dart';

enum _Mode { password, phone }

enum _PhoneStep { enter, code }

/// Sign in with password (email, mobile or admission number) or a WhatsApp/SMS
/// code; demo personas in DEMO builds. Accounts are created by the institute.
class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _identifier = TextEditingController();
  final _password = TextEditingController();
  final _phone = TextEditingController();
  final _code = TextEditingController();
  var _mode = _Mode.password;
  var _step = _PhoneStep.enter;
  var _obscure = true;
  var _busy = false;
  String? _error;
  String? _sentTo;

  @override
  void dispose() {
    _identifier.dispose();
    _password.dispose();
    _phone.dispose();
    _code.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action, {VoidCallback? onError}) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } on ApiException catch (e) {
      onError?.call();
      if (mounted) setState(() => _error = e.message);
    } on UnsupportedRoleException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _signInWithPassword() async {
    if (_identifier.text.trim().length < 3) return setState(() => _error = 'Enter your email, mobile number or admission number');
    if (_password.text.isEmpty) return setState(() => _error = 'Enter your password');
    TextInput.finishAutofillContext();
    await _run(
      () => ref.read(sessionControllerProvider.notifier).signInWithPassword(_identifier.text, _password.text),
      onError: _password.clear,
    );
  }

  Future<void> _sendCode() async {
    final phone = normalizePhone(_phone.text);
    if (phone == null) return setState(() => _error = 'Enter a valid 10-digit mobile number');
    await _run(() async {
      await ref.read(authRepositoryProvider).sendOtp(phone);
      setState(() {
        _sentTo = phone;
        _step = _PhoneStep.code;
      });
    });
  }

  Future<void> _verifyCode() async {
    if (!RegExp(r'^\d{6}$').hasMatch(_code.text)) return setState(() => _error = 'Enter the 6-digit code');
    await _run(() => ref.read(sessionControllerProvider.notifier).verifyOtp(_sentTo!, _code.text));
  }

  @override
  Widget build(BuildContext context) {
    final notice = switch (ref.watch(sessionControllerProvider).value) {
      SignedOut(:final notice) => notice,
      _ => null,
    };
    final demo = ref.watch(appConfigProvider).demo;

    return AuthLayout(
      kicker: 'Sign in',
      title: 'Welcome back',
      subtitle: 'Student and parent portal. Your institute creates your account.',
      children: [
        if (notice != null && _error == null) ...[IssueLine(notice, kind: IssueKind.needed), const SizedBox(height: 14)],
        SegmentedChoice<_Mode>(
          label: 'Sign-in method',
          value: _mode,
          options: const [(_Mode.password, 'Password'), (_Mode.phone, 'Phone OTP')],
          onChanged: (m) => setState(() {
            _mode = m;
            _error = null;
          }),
        ),
        const SizedBox(height: 16),
        if (_mode == _Mode.password) ..._passwordForm() else ..._phoneForm(),
        if (demo) const _DemoPersonas(),
      ],
    );
  }

  List<Widget> _passwordForm() => [
        AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                key: const Key('identifier'),
                controller: _identifier,
                enabled: !_busy,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autocorrect: false,
                autofillHints: const [AutofillHints.username, AutofillHints.email],
                decoration: const InputDecoration(labelText: 'Email, mobile or admission no.', hintText: 'you@example.com · 98470 11223 · ELHS2026002'),
              ),
              const SizedBox(height: 12),
              TextField(
                key: const Key('password'),
                controller: _password,
                enabled: !_busy,
                obscureText: _obscure,
                autocorrect: false,
                enableSuggestions: false,
                autofillHints: const [AutofillHints.password],
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _signInWithPassword(),
                decoration: InputDecoration(
                  labelText: 'Password',
                  suffixIcon: IconButton(
                    tooltip: _obscure ? 'Show password' : 'Hide password',
                    icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (_error != null) ...[const SizedBox(height: 10), IssueLine(_error!)],
        const SizedBox(height: 16),
        ExaButton.primary(key: const Key('sign-in'), label: 'Sign in', loading: _busy, expand: true, onPressed: _signInWithPassword),
        const SizedBox(height: 8),
        const MetaText('Forgot your password? Ask your branch office to set a new one.'),
      ];

  List<Widget> _phoneForm() {
    if (_step == _PhoneStep.enter) {
      return [
        TextField(
          controller: _phone,
          enabled: !_busy,
          keyboardType: TextInputType.phone,
          autofillHints: const [AutofillHints.telephoneNumber],
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _sendCode(),
          decoration: const InputDecoration(labelText: 'Phone', hintText: '+91 98••• ••210'),
        ),
        if (_error != null) ...[const SizedBox(height: 10), IssueLine(_error!)],
        const SizedBox(height: 16),
        ExaButton.primary(label: 'Send code', loading: _busy, expand: true, onPressed: _sendCode),
      ];
    }
    return [
      Text('We sent a 6-digit code to $_sentTo on WhatsApp (SMS if WhatsApp is unavailable). It expires in 5 minutes.',
          style: const TextStyle(fontSize: 13, color: ExaColors.neutral700)),
      const SizedBox(height: 12),
      TextField(
        controller: _code,
        enabled: !_busy,
        autofocus: true,
        keyboardType: TextInputType.number,
        autofillHints: const [AutofillHints.oneTimeCode],
        inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(6)],
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 20, letterSpacing: 6),
        onSubmitted: (_) => _verifyCode(),
        decoration: const InputDecoration(labelText: 'Code'),
      ),
      if (_error != null) ...[const SizedBox(height: 10), IssueLine(_error!)],
      const SizedBox(height: 16),
      ExaButton.primary(label: 'Verify & sign in', loading: _busy, expand: true, onPressed: _verifyCode),
      Align(
        alignment: Alignment.centerLeft,
        child: ExaButton(
          variant: ExaButtonVariant.ghost,
          label: 'Change number',
          onPressed: _busy ? null : () => setState(() => _step = _PhoneStep.enter),
        ),
      ),
    ];
  }
}

/// "Demo · open as" — seeded student/parent personas (DEMO builds, demo server).
class _DemoPersonas extends ConsumerStatefulWidget {
  const _DemoPersonas();

  @override
  ConsumerState<_DemoPersonas> createState() => _DemoPersonasState();
}

class _DemoPersonasState extends ConsumerState<_DemoPersonas> {
  String? _busyEmail;
  String? _error;

  Future<void> _open(DemoPersona p) async {
    setState(() {
      _busyEmail = p.email;
      _error = null;
    });
    try {
      await ref.read(sessionControllerProvider.notifier).demoSignIn(p.email);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busyEmail = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final personas = ref.watch(demoPersonasProvider);
    final list = personas.value ?? const <DemoPersona>[];
    if (list.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: DecoratedBox(
        decoration: const BoxDecoration(border: Border(top: BorderSide(color: ExaColors.divider))),
        child: Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Kicker('Demo · open as'),
              const SizedBox(height: 8),
              for (final p in list)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: ExaButton(
                    key: Key('demo-${p.label.toLowerCase()}'),
                    label: '${p.label} · ${p.name} (${p.scope})',
                    loading: _busyEmail == p.email,
                    expand: true,
                    onPressed: _busyEmail == null ? () => _open(p) : null,
                  ),
                ),
              if (_error != null) IssueLine(_error!),
              const MetaText('Demo mode is on — personas sign in without a code. Never enabled in production.'),
            ],
          ),
        ),
      ),
    );
  }
}
