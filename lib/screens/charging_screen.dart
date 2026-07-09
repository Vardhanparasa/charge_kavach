import 'package:flutter/material.dart';

class ChargingScreen extends StatefulWidget {
  const ChargingScreen({super.key});

  @override
  State<ChargingScreen> createState() => _ChargingScreenState();
}

class _ChargingScreenState extends State<ChargingScreen> {
  bool isCharging = false;

  int battery = 0;

  String duration = "00:00";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0D1B12),

      appBar: AppBar(
        backgroundColor: const Color(0xff123524),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Charging",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              const SizedBox(height: 10),

              const Text(
                "Charging Status",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                isCharging
                    ? "Vehicle is charging..."
                    : "Ready to Start Charging",
                style: TextStyle(
                  color: isCharging
                      ? Colors.greenAccent
                      : Colors.white70,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 30),

              AnimatedContainer(
                duration: const Duration(milliseconds: 400),

                width: 190,
                height: 330,

                decoration: BoxDecoration(
                  color: const Color(0xff1B4332),

                  borderRadius: BorderRadius.circular(28),

                  border: Border.all(
                    color: Colors.greenAccent,
                    width: 3,
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.greenAccent.withOpacity(0.35),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),

                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 500),

                      width: double.infinity,

                      height: battery * 3.0,

                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xff00E676),
                            Color(0xff00C853),
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),

                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(24),
                          bottomRight: Radius.circular(24),
                        ),
                      ),
                    ),

                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.battery_charging_full,
                          size: 60,
                          color: isCharging
                              ? Colors.greenAccent
                              : Colors.white70,
                        ),

                        const SizedBox(height: 12),

                        Text(
                          "$battery%",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Card(
                color: const Color(0xff1B4332),

                elevation: 6,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),

                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(
                        isCharging
                            ? Icons.bolt
                            : Icons.power_off,
                        color: isCharging
                            ? Colors.greenAccent
                            : Colors.redAccent,
                      ),

                      title: const Text(
                        "Charging Status",
                        style: TextStyle(color: Colors.white),
                      ),

                      trailing: Text(
                        isCharging
                            ? "ACTIVE"
                            : "STOPPED",
                        style: TextStyle(
                          color: isCharging
                              ? Colors.greenAccent
                              : Colors.redAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const Divider(color: Colors.white24),

                    ListTile(
                      leading: const Icon(
                        Icons.timer,
                        color: Colors.orangeAccent,
                      ),

                      title: const Text(
                        "Duration",
                        style: TextStyle(color: Colors.white),
                      ),

                      trailing: Text(
                        duration,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const Divider(color: Colors.white24),

                    ListTile(
                      leading: const Icon(
                        Icons.ev_station,
                        color: Colors.lightBlueAccent,
                      ),

                      title: const Text(
                        "Battery Level",
                        style: TextStyle(color: Colors.white),
                      ),

                      trailing: Text(
                        "$battery %",
                        style: const TextStyle(
                          color: Colors.greenAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isCharging
                        ? Colors.redAccent
                        : Colors.green,

                    foregroundColor: Colors.white,

                    elevation: 8,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),

                  onPressed: () {
                    setState(() {
                      isCharging = !isCharging;

                      if (isCharging) {
                        battery = 75;
                        duration = "00:45";
                      } else {
                        battery = 0;
                        duration = "00:00";
                      }
                    });
                  },

                  icon: Icon(
                    isCharging
                        ? Icons.stop_circle
                        : Icons.play_circle_fill,
                    size: 28,
                  ),

                  label: Text(
                    isCharging
                        ? "STOP CHARGING"
                        : "START CHARGING",
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}