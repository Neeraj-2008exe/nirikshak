// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../app/app_exceptions.dart';
import '../client.dart';
import '../data/providers.dart';
import '../widgets/error_state_view.dart';
import '../widgets/loading_state_view.dart';
import 'home_shell.dart';

/// Verifies that the signed-in account is a registered officer before
/// showing [HomeShell].
class OfficerGate extends ConsumerWidget {
  const OfficerGate({super.key});

  Future<void> _signOut() async {
    await client.auth.signOutDevice();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final officerAsync = ref.watch(officerProvider);
    final useFakeBackend = ref.watch(useFakeBackendProvider);

    return officerAsync.when(
      loading: () => const Scaffold(
        body: LoadingStateView(message: 'Loading officer profile...'),
      ),
      error: (error, _) {
        if (isNotAnOfficerError(error)) {
          return Scaffold(
            body: ErrorStateView(
              icon: Icons.person_off_outlined,
              title: 'Access unavailable',
              message: 'This account is not registered as an officer',
              onSecondaryAction: useFakeBackend ? null : _signOut,
              secondaryLabel: useFakeBackend ? null : 'Sign out',
            ),
          );
        }
        return Scaffold(
          body: ErrorStateView(
            title: 'Could not load officer profile',
            message: '$error',
            onRetry: () => ref.invalidate(officerProvider),
            onSecondaryAction: useFakeBackend ? null : _signOut,
            secondaryLabel: useFakeBackend ? null : 'Sign out',
          ),
        );
      },
      data: (officer) => HomeShell(
        officer: officer,
        onSignOut: useFakeBackend ? null : _signOut,
      ),
    );
  }
}
