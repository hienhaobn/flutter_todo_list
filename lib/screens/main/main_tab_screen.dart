import 'package:flutter/material.dart';
import 'package:flutter_provider/providers/navigation_provider.dart';
import 'package:flutter_provider/screens/main/analytics_screen.dart';
import 'package:flutter_provider/screens/main/favorite_screen.dart';
import 'package:flutter_provider/screens/main/home_screen.dart';
import 'package:flutter_provider/screens/main/profile_screen.dart';
import 'package:provider/provider.dart';

class MainTabScreen extends StatelessWidget {
  final List<Widget> _screens = [
    HomeScreen(),
    AnalyticsScreen(),
    FavoriteScreen(),
    ProfileScreen(),
  ];
  final List<BottomNavigationBarItem> _bottomBarItems = [
    BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
    BottomNavigationBarItem(
      icon: Icon(Icons.analytics_outlined),
      label: "Analytics",
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.favorite_outline),
      label: "Favorite",
    ),
    BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
  ];

  MainTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NavigationProvider>(
      builder: (context, navigationProvider, child) {
        return Scaffold(
          body: IndexedStack(
            index: navigationProvider.currentIndex,
            children: _screens,
          ),
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: navigationProvider.currentIndex,
            items: _bottomBarItems,
            onTap: navigationProvider.setCurrentIndex,
          ),
        );
      },
    );
  }
}
