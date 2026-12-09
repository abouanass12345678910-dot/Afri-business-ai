import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/app.dart';
import '../../app/l10n/app_strings.dart';
import '../../features/auth/presentation/providers/auth_providers.dart';

/// Scaffold responsive avec barre inférieure sur mobile et rail latéral sur grand écran.
class MainScaffold extends ConsumerWidget {
  final Widget child;
  final String currentLocation;

  const MainScaffold({
    super.key,
    required this.child,
    required this.currentLocation,
  });

  static const List<String> _routes = [
    '/dashboard',
    '/activity',
    '/carpentry',
    '/ai',
    '/account',
  ];

  int _indexForLocation(String location) {
    final idx = _routes.indexWhere((route) => location.startsWith(route));
    return idx < 0 ? 0 : idx;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final strings = AppStrings(languageCode: locale.languageCode);
    final selectedIndex = _indexForLocation(currentLocation);
    final isWideScreen = MediaQuery.sizeOf(context).width >= 720;

    final destinations = [
      NavigationDestination(
        icon: const Icon(Icons.dashboard_outlined),
        selectedIcon: const Icon(Icons.dashboard),
        label: strings.navDashboard,
      ),
      NavigationDestination(
        icon: const Icon(Icons.swap_vert_circle_outlined),
        selectedIcon: const Icon(Icons.swap_vert_circle),
        label: strings.navActivity,
      ),
      NavigationDestination(
        icon: const Icon(Icons.carpenter_outlined),
        selectedIcon: const Icon(Icons.carpenter),
        label: strings.navCarpentry,
      ),
      NavigationDestination(
        icon: const Icon(Icons.auto_awesome_outlined),
        selectedIcon: const Icon(Icons.auto_awesome),
        label: strings.navAi,
      ),
      NavigationDestination(
        icon: const Icon(Icons.account_circle_outlined),
        selectedIcon: const Icon(Icons.account_circle),
        label: strings.navAccount,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.appName),
        actions: [
          IconButton(
            tooltip: strings.settingsTitle,
            icon: const Icon(Icons.palette_outlined),
            onPressed: () => context.go('/settings'),
          ),
          IconButton(
            tooltip: strings.logoutButton,
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authControllerProvider.notifier).signOut();
              if (context.mounted) {
                context.go('/login');
              }
            },
          ),
        ],
      ),
      body: Row(
        children: [
          if (isWideScreen)
            NavigationRail(
              selectedIndex: selectedIndex,
              onDestinationSelected: (index) => context.go(_routes[index]),
              labelType: NavigationRailLabelType.all,
              destinations: destinations
                  .map(
                    (d) => NavigationRailDestination(
                      icon: d.icon,
                      selectedIcon: d.selectedIcon,
                      label: Text(d.label),
                    ),
                  )
                  .toList(),
            ),
          if (isWideScreen) const VerticalDivider(width: 1),
          Expanded(child: child),
        ],
      ),
      bottomNavigationBar: isWideScreen
          ? null
          : NavigationBar(
              selectedIndex: selectedIndex,
              onDestinationSelected: (index) => context.go(_routes[index]),
              destinations: destinations,
            ),
    );
  }
}
