import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  double voltage = 0.0;
  double current = 0.0;
  double power = 0.0;
  double energy = 0.0;
  double cost = 0.0;

  bool charging = false;
  bool output = false;
  bool connected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0D1B12),

      appBar: AppBar(
        backgroundColor: const Color(0xff123524),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Dashboard",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
            color: Colors.white,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),

        child: Column(
          children: [
            //----------------------------------------
            // Connection Card
            //----------------------------------------

            Container(
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: const Color(0xff1B4332),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.18),
                    blurRadius: 15,
                    spreadRadius: 1,
                  )
                ],
              ),

              child: Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: connected
                        ? Colors.greenAccent
                        : Colors.redAccent,

                    child: Icon(
                      connected
                          ? Icons.bluetooth_connected
                          : Icons.bluetooth_disabled,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(width: 18),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Device Status",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        connected
                            ? "CONNECTED"
                            : "DISCONNECTED",
                        style: TextStyle(
                          color: connected
                              ? Colors.greenAccent
                              : Colors.redAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            //----------------------------------------
            // Cards
            //----------------------------------------

            Row(
              children: [
                Expanded(
                  child: dashboardCard(
                    "Voltage",
                    "${voltage.toStringAsFixed(1)} V",
                    Icons.flash_on,
                    Colors.orangeAccent,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: dashboardCard(
                    "Power",
                    "${power.toStringAsFixed(1)} W",
                    Icons.bolt,
                    Colors.lightBlueAccent,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: dashboardCard(
                    "Current",
                    "${current.toStringAsFixed(1)} A",
                    Icons.electric_bolt,
                    Colors.greenAccent,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: dashboardCard(
                    "Energy",
                    "${energy.toStringAsFixed(2)} kWh",
                    Icons.battery_charging_full,
                    Colors.deepPurpleAccent,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            dashboardCard(
              "Estimated Cost",
              "₹ ${cost.toStringAsFixed(2)}",
              Icons.currency_rupee,
              Colors.amber,
            ),

            const SizedBox(height: 22),

            //----------------------------------------
            // Status Card
            //----------------------------------------

            Container(
              decoration: BoxDecoration(
                color: const Color(0xff1B4332),
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                children: [
                  statusTile(
                    "Output",
                    output ? "ON" : "OFF",
                    Icons.power,
                  ),

                  const Divider(color: Colors.white24),

                  statusTile(
                    "Charging",
                    charging ? "YES" : "NO",
                    Icons.ev_station,
                  ),

                  const Divider(color: Colors.white24),

                  statusTile(
                    "Safety",
                    "NORMAL",
                    Icons.security,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            //----------------------------------------
            // Buttons
            //----------------------------------------

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(0, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    onPressed: () {
                      setState(() {
                        charging = true;
                        output = true;
                      });
                    },

                    icon: const Icon(Icons.play_arrow),

                    label: const Text(
                      "START",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(0, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),

                    onPressed: () {
                      setState(() {
                        charging = false;
                        output = false;
                      });
                    },

                    icon: const Icon(Icons.stop),

                    label: const Text(
                      "STOP",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade800,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(0, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                onPressed: () {
                  setState(() {
                    voltage = 0;
                    current = 0;
                    power = 0;
                    energy = 0;
                    cost = 0;
                    charging = false;
                    output = false;
                    connected = false;
                  });
                },

                icon: const Icon(Icons.refresh),

                label: const Text(
                  "RESET",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboardCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 20,
        horizontal: 10,
      ),

      decoration: BoxDecoration(
        color: const Color(0xff1B4332),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(.18),
            blurRadius: 10,
          )
        ],
      ),

      child: Column(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: color.withOpacity(.18),
            child: Icon(
              icon,
              color: color,
              size: 28,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget statusTile(
    String title,
    String value,
    IconData icon,
  ) {
    return ListTile(
      leading: Icon(
        icon,
        color: Colors.greenAccent,
      ),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white),
      ),
      trailing: Text(
        value,
        style: const TextStyle(
          color: Colors.greenAccent,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}