import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/currency_formatter.dart';
import '../../core/widgets/main_scaffold.dart';
import '../../features/auth/presentation/providers/auth_providers.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../app.dart';
import '../l10n/app_strings.dart';

/// Fournisseur du routeur GoRouter avec redirection selon l'état d'authentification.
final Provider<GoRouter> appRouterProvider = Provider<GoRouter>((ref) {
  final authUser = ref.watch(authControllerProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final location = state.matchedLocation;
      final isAuthRoute = location == '/login' || location == '/register';

      if (authUser == null && !isAuthRoute) {
        return '/login';
      }
      if (authUser != null && isAuthRoute) {
        return '/dashboard';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MainScaffold(
            currentLocation: state.matchedLocation,
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const _SectionPlaceholderView(
              sectionKey: 'dashboard',
              showCurrencyDemo: true,
            ),
          ),
          GoRoute(
            path: '/activity',
            builder: (context, state) => const _SectionPlaceholderView(
              sectionKey: 'activity',
            ),
          ),
          GoRoute(
            path: '/carpentry',
            builder: (context, state) => const _SectionPlaceholderView(
              sectionKey: 'carpentry',
            ),
          ),
          GoRoute(
            path: '/ai',
            builder: (context, state) => const _SectionPlaceholderView(
              sectionKey: 'ai',
            ),
          ),
          GoRoute(
            path: '/account',
            builder: (context, state) => const _AccountSummaryView(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const _AppearanceSettingsView(),
          ),
        ],
      ),
    ],
  );
});

class _SectionPlaceholderView extends ConsumerWidget {
  final String sectionKey;
  final bool showCurrencyDemo;

  const _SectionPlaceholderView({
    required this.sectionKey,
    this.showCurrencyDemo = false,
  });

  String _titleForKey(AppStrings strings) {
    switch (sectionKey) {
      case 'activity':
        return strings.navActivity;
      case 'carpentry':
        return strings.navCarpentry;
      case 'ai':
        return strings.navAi;
      case 'account':
        return strings.navAccount;
      case 'dashboard':
      default:
        return strings.navDashboard;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final strings = AppStrings(languageCode: locale.languageCode);
    final title = _titleForKey(strings);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    strings.phaseBanner,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    strings.sectionPlaceholder(title),
                    textAlign: TextAlign.center,
                  ),
                  if (showCurrencyDemo) ...[
                    const SizedBox(height: 14),
                    Text(
                      CurrencyFormatter.formatFcfa(2000),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AccountSummaryView extends ConsumerWidget {
  const _AccountSummaryView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider);
    final locale = ref.watch(localeProvider);
    final strings = AppStrings(languageCode: locale.languageCode);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    strings.navAccount,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  if (user != null) ...[
                    Text(user.fullName, style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text(user.email),
                  ],
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: () async {
                      await ref.read(authControllerProvider.notifier).signOut();
                      if (context.mounted) {
                        context.go('/login');
                      }
                    },
                    icon: const Icon(Icons.logout),
                    label: Text(strings.logoutButton),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AppearanceSettingsView extends ConsumerWidget {
  const _AppearanceSettingsView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);
    final strings = AppStrings(languageCode: locale.languageCode);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      strings.themeLabel,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<ThemeMode>(
                      segments: [
                        ButtonSegment<ThemeMode>(
                          value: ThemeMode.system,
                          label: Text(strings.themeSystem),
                        ),
                        ButtonSegment<ThemeMode>(
                          value: ThemeMode.light,
                          label: Text(strings.themeLight),
                        ),
                        ButtonSegment<ThemeMode>(
                          value: ThemeMode.dark,
                          label: Text(strings.themeDark),
                        ),
                      ],
                      selected: {themeMode},
                      onSelectionChanged: (selection) {
                        if (selection.isNotEmpty) {
                          ref.read(themeModeProvider.notifier).state =
                              selection.first;
                        }
                      },
                    ),
                    const SizedBox(height: 24),
                    Text(
                      strings.languageLabel,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<String>(
                      segments: [
                        ButtonSegment<String>(
                          value: 'fr',
                          label: Text(strings.langFrench),
                        ),
                        ButtonSegment<String>(
                          value: 'en',
                          label: Text(strings.langEnglish),
                        ),
                      ],
                      selected: {locale.languageCode},
                      onSelectionChanged: (selection) {
                        if (selection.isNotEmpty) {
                          ref.read(localeProvider.notifier).state =
                              Locale(selection.first);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
