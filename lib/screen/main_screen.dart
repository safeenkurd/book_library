import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../storage/app_provider.dart';
import '../widget/app/bottom_navigation_bar_widget.dart';
import 'discover_screen.dart';
import 'home_screen.dart';

class MainScreen extends StatefulWidget {
  static const routeName = '/main-screen';
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  static const _navItems = [
    BottomNavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      label: 'Home',
    ),
    BottomNavItem(
      icon: Icons.explore_outlined,
      activeIcon: Icons.explore_rounded,
      label: 'Discover',
    ),
  ];

  Widget _screens(int index) {
    switch (index) {
      case 1:
        return const DiscoverScreen();
      case 0:
      default:
        return const HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppProvider>(context);

    return Scaffold(
      body: _screens(app.tabIndex),
      bottomNavigationBar: BottomNavigationBarWidget(
        currentIndex: app.tabIndex,
        items: _navItems,
        onTap: (index) => app.tabIndex = index,
      ),
    );
  }
}
