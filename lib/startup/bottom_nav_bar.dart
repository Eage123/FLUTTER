import 'package:flutter/material.dart';
import 'package:immo_vente/views/favorite_page.dart';
import 'package:immo_vente/views/profile_page.dart';
import 'package:immo_vente/views/property_add_page.dart';
import 'package:immo_vente/views/property_list_page.dart';
import 'package:immo_vente/views/setting_page.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;


  static const List<Widget> _pages = <Widget>[
    PropertyListPage(),
    FavorisPage(),
    ProfilePage(),
    SettingPage()
  ];

  @override
  Widget build(BuildContext context) {
    final themeColor = Colors.blue.shade900;

    return Scaffold(
      extendBody: true,
      body: _pages[_selectedIndex],


      floatingActionButton: FloatingActionButton(
        backgroundColor: themeColor,
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PropertyAddPage()),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        color: Colors.white,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home_rounded, 0),
              _buildNavItem(Icons.favorite_rounded, 1),
              const SizedBox(width: 40),
              _buildNavItem(Icons.person_rounded, 2),
              _buildNavItem(Icons.settings_rounded, 3),
            ],
          ),
        ),
      ),
    );
  }

  // Widget utilitaire pour les icônes de navigation
  Widget _buildNavItem(IconData icon, int index) {
    final isSelected = _selectedIndex == index;
    final themeColor = Colors.blue.shade900;

    return IconButton(
      icon: Icon(
        icon,
        color: isSelected ? themeColor : Colors.grey.shade400,
        size: 28,
      ),
      onPressed: () => setState(() => _selectedIndex = index),
    );
  }
}