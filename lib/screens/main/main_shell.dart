import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_constants.dart';
import '../../theme/app_colors.dart';
import '../../utils/responsive.dart';
import '../../widgets/gov_app_bar.dart';
import '../advisory/advisory_screen.dart';
import '../home/home_screen.dart';
import '../market/market_screen.dart';
import '../profile/profile_screen.dart';
import '../services/services_screen.dart';

class MainShell extends StatelessWidget {
  const MainShell({required this.tab, super.key});

  final int tab;

  static const paths = [
    '/home',
    '/advisory',
    '/market',
    '/services',
    '/profile',
  ];

  @override
  Widget build(BuildContext context) {
    final screens = const [
      HomeScreen(),
      AdvisoryScreen(),
      MarketScreen(),
      ServicesScreen(),
      ProfileScreen(),
    ];

    final destinations = const [
      NavigationDestination(
        icon: Icon(Icons.home_outlined),
        selectedIcon: Icon(Icons.home),
        label: 'Home',
      ),
      NavigationDestination(
        icon: Icon(Icons.eco_outlined),
        selectedIcon: Icon(Icons.eco),
        label: 'Advisory',
      ),
      NavigationDestination(
        icon: Icon(Icons.storefront_outlined),
        selectedIcon: Icon(Icons.storefront),
        label: 'Market',
      ),
      NavigationDestination(
        icon: Icon(Icons.account_balance_outlined),
        selectedIcon: Icon(Icons.account_balance),
        label: 'Services',
      ),
      NavigationDestination(
        icon: Icon(Icons.person_outline),
        selectedIcon: Icon(Icons.person),
        label: 'Profile',
      ),
    ];

    final useRail =
        Responsive.isTablet(context) || Responsive.isDesktop(context);

    return Scaffold(
      appBar: GovAppBar(
        title: AppConstants.appName,
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => context.push('/notifications'),
            icon: const Badge(
              backgroundColor: AppColors.saffron,
              child: Icon(Icons.notifications_outlined),
            ),
          ),
        ],
      ),
      body: Row(
        children: [
          if (useRail)
            NavigationRail(
              selectedIndex: tab,
              labelType: NavigationRailLabelType.all,
              onDestinationSelected: (index) => context.go(paths[index]),
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: Text('Home'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.eco_outlined),
                  selectedIcon: Icon(Icons.eco),
                  label: Text('Advisory'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.storefront_outlined),
                  selectedIcon: Icon(Icons.storefront),
                  label: Text('Market'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.account_balance_outlined),
                  selectedIcon: Icon(Icons.account_balance),
                  label: Text('Services'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: Text('Profile'),
                ),
              ],
            ),
          Expanded(child: screens[tab]),
        ],
      ),
      bottomNavigationBar: useRail
          ? null
          : NavigationBar(
              selectedIndex: tab,
              onDestinationSelected: (index) => context.go(paths[index]),
              destinations: destinations,
            ),
    );
  }
}
