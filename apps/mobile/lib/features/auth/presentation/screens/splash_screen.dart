import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/feedback.dart';
import '../providers/auth_providers.dart';

/// Shown while the stored session is checked, and when the server cannot be reached.
class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionControllerProvider);
    return Scaffold(
      backgroundColor: ExaColors.surface,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: session.hasError && !session.isLoading
                  ? BlueprintCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text('Could not reach Exatech', style: Theme.of(context).textTheme.titleLarge),
                          const SizedBox(height: 6),
                          IssueLine(_message(session.error)),
                          const SizedBox(height: 16),
                          ExaButton.primary(
                            label: 'Try again',
                            icon: Icons.refresh,
                            onPressed: () => ref.read(sessionControllerProvider.notifier).refreshUser(),
                          ),
                          const SizedBox(height: 8),
                          ExaButton(label: 'Sign in again', onPressed: () => ref.read(sessionControllerProvider.notifier).signOut()),
                        ],
                      ),
                    )
                  : const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _Brand(),
                        SizedBox(height: 20),
                        SizedBox(width: 160, child: LinearProgressIndicator(minHeight: 2)),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  static String _message(Object? e) => e is ApiException ? e.message : 'Something went wrong. Try again.';
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 36, height: 36, color: ExaColors.accent, alignment: Alignment.center, child: const Text('E', style: TextStyle(color: Colors.white, fontFamily: ExaFonts.heading, fontWeight: FontWeight.w700, fontSize: 24))),
          const SizedBox(width: 10),
          Text('Exatech', style: Theme.of(context).textTheme.headlineMedium),
        ],
      );
}
