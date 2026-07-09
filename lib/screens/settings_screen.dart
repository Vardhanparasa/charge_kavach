import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theme/theme_provider.dart';

class SettingsScreen extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final TextEditingController rateController =
      TextEditingController(text: "8.50");

  @override
  void dispose() {
    rateController.dispose();
    super.dispose();
  }

  Widget buildCard(BuildContext context, Widget child) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Settings",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          buildCard(
            context,
            SwitchListTile(
              value: themeProvider.isDark,
              onChanged: (value) {
                context.read<ThemeProvider>().toggleTheme(value);
              },
              activeColor: Colors.greenAccent,
              secondary: Icon(
                themeProvider.isDark
                    ? Icons.dark_mode
                    : Icons.light_mode,
                color: Colors.greenAccent,
              ),
              title: Text(
                themeProvider.isDark
                    ? "Dark Mode"
                    : "Light Mode",
              ),
            ),
          ),

          const SizedBox(height: 18),

          buildCard(
            context,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.currency_rupee,
                      color: Colors.green,
                    ),
                    SizedBox(width: 10),
                    Text(
                      "Electricity Rate",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: rateController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    filled: true,
                    labelText: "Rate Per Unit",
                    suffixText: "₹",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          buildCard(
            context,
            const ListTile(
              leading: Icon(
                Icons.bluetooth,
                color: Colors.green,
              ),
              title: Text("Bluetooth"),
              subtitle: Text("Not Connected"),
            ),
          ),

          const SizedBox(height: 18),

          buildCard(
            context,
            const ListTile(
              leading: Icon(
                Icons.info_outline,
                color: Colors.green,
              ),
              title: Text("About"),
              subtitle: Text(
                "Charge Kavach\nVersion 1.0.0",
              ),
            ),
          ),

          const SizedBox(height: 18),

          buildCard(
            context,
            Column(
              children: [
                const ListTile(
                  leading: Icon(
                    Icons.restore,
                    color: Colors.red,
                  ),
                  title: Text("Reset Settings"),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      rateController.text = "8.50";

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Settings Reset Successfully",
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      "RESET",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}