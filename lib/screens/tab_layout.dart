import 'package:flutter/material.dart';
import 'home/home_screen.dart';
import 'history/history_screen.dart';
import 'support/help_screen.dart';
import 'profile/profile_screen.dart';

class TabLayout extends StatefulWidget {
  const TabLayout({super.key});

  @override
  State<TabLayout> createState() => _TabLayoutState();
}

class _TabLayoutState extends State<TabLayout> {
  int _selectedIndex = 0;

  // Define your colors - updated to match requirements
  static const Color primaryColor = Colors.yellow; // Yellow color
  static const Color tabBarBackground = Colors.white; // Changed to white
  static const Color inactiveColor = Colors.black; // Changed to black
  static const Color activeIconBackground =
      primaryColor; // Yellow background for active
  static const Color activeIconColor = Colors.black; // Black icon when active

  // Screens for each tab
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(),
      const HistoryScreen(), // History screen now active
      const SupportScreen(), // active now
      const ProfileScreen(), // active now
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: false, // Changed to false for straight edge
      body: _screens[_selectedIndex],
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBottomNavBar() {
    final List<BottomNavigationBarItem> navItems = [
      _buildNavItem(
        icon: Icons.home_outlined,
        activeIcon: Icons.home,
        label: 'Home',
        index: 0,
      ),
      _buildNavItem(
        icon: Icons.vpn_key_outlined,
        activeIcon: Icons.vpn_key,
        label: 'History',
        index: 1,
      ),
      _buildNavItem(
        icon: Icons.help_outline,
        activeIcon: Icons.help,
        label: 'Help',
        index: 2,
      ),
      _buildNavItem(
        icon: Icons.person_outlined,
        activeIcon: Icons.person,
        label: 'Profile',
        index: 3,
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: tabBarBackground,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: const Offset(0, -2),
            blurRadius: 8,
          ),
        ],
      ),
      child: BottomNavigationBar(
        items: navItems,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: tabBarBackground,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedItemColor: Colors.black,
        unselectedItemColor: inactiveColor,
        selectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
  }) {
    return BottomNavigationBarItem(
      icon: _buildIcon(icon, index),
      activeIcon: _buildIcon(activeIcon, index, isActive: true),
      label: label,
    );
  }

  Widget _buildIcon(IconData icon, int index, {bool isActive = false}) {
    return Container(
      width: 36,
      height: 36,
      margin: const EdgeInsets.only(top: 4),
      decoration: BoxDecoration(
        color: isActive ? activeIconBackground : Colors.transparent,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Icon(
        icon,
        size: 24,
        color: isActive ? activeIconColor : inactiveColor,
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
}
