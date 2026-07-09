import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theme/theme_provider.dart';
import '../widgets/animated_logo.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/glowing_button.dart';
import '../widgets/status_card.dart';

class HomeScreen extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) onThemeChanged;

  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ConnectionStateType connectionState =
      ConnectionStateType.disconnected;

  void connectDevice() {
    setState(() {
      connectionState = ConnectionStateType.searching;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      setState(() {
        connectionState = ConnectionStateType.connected;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.green,
          content: Text("Charge Kavach Connected Successfully"),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      drawer: DrawerMenu(
        isDarkMode: themeProvider.isDark,
        onThemeChanged: (value) {
          context.read<ThemeProvider>().toggleTheme(value);
        },
      ),

      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Charge Kavach",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              const SizedBox(height: 20),

              const AnimatedLogo(),

              const SizedBox(height: 25),

              Text(
                "⚡ CHARGE KAVACH",
                style: TextStyle(
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                "Smart EV Charging Protection",
                style: TextStyle(
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 30),

              StatusCard(
                state: connectionState,
              ),

              const SizedBox(height: 25),

              GlowingButton(
                text: connectionState ==
                        ConnectionStateType.connected
                    ? "CONNECTED"
                    : "CONNECT DEVICE",

                icon: connectionState ==
                        ConnectionStateType.connected
                    ? Icons.check_circle
                    : Icons.bluetooth,

                onPressed: () {
                  if (connectionState !=
                      ConnectionStateType.connected) {
                    connectDevice();
                  }
                },
              ),

              const SizedBox(height: 30),

              Card(
                elevation: 5,
                child: Column(
                  children: const [
                    ListTile(
                      leading: Icon(
                        Icons.flash_on,
                        color: Colors.amber,
                      ),
                      title: Text("Voltage"),
                      trailing: Text(
                        "-- V",
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(
                        Icons.bolt,
                        color: Colors.lightBlue,
                      ),
                      title: Text("Current"),
                      trailing: Text(
                        "-- A",
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(
                        Icons.electric_meter,
                        color: Colors.orange,
                      ),
                      title: Text("Power"),
                      trailing: Text(
                        "-- W",
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Card(
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text(
                        "Welcome to Charge Kavach",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Monitor your EV charging safely and efficiently using ESP32 BLE.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.color,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Text(
                "Powered by ESP32 BLE",
                style: TextStyle(
                  color: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.color,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                "Version 1.0",
                style: TextStyle(
                  color: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.color,
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}