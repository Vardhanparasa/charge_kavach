import 'package:flutter/material.dart';

import '../screens/dashboard_screen.dart';
import '../screens/charging_screen.dart';
import '../screens/history_screen.dart';
import '../screens/settings_screen.dart';

class DrawerMenu extends StatelessWidget {
  final bool isDarkMode;
  final Function(bool) onThemeChanged;

  const DrawerMenu({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF0B0F0C),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            height: 220,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF39D353),
                  Color(0xFF1F6F43),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 42,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.bolt_rounded,
                      color: Colors.green,
                      size: 45,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "Charge Kavach",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "Smart EV Protection",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 15),

          _drawerItem(
            context,
            Icons.dashboard_rounded,
            "Dashboard",
            const DashboardScreen(),
          ),

          _drawerItem(
            context,
            Icons.ev_station_rounded,
            "Charging",
            const ChargingScreen(),
          ),

          _drawerItem(
            context,
            Icons.history_rounded,
            "History",
            const HistoryScreen(),
          ),

          _drawerItem(
            context,
            Icons.settings_rounded,
            "Settings",
            SettingsScreen(
              isDarkMode: isDarkMode,
              onThemeChanged: onThemeChanged,
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context,
    IconData icon,
    String title,
    Widget page,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 5,
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        leading: Icon(
          icon,
          color: const Color(0xFF39D353),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        hoverColor: Colors.green.withValues(alpha: 0.15),
        onTap: () {
          Navigator.pop(context);

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => page,
            ),
          );
        },
      ),
    );
  }
}