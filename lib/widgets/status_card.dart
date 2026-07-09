import 'package:flutter/material.dart';

enum ConnectionStateType {
  disconnected,
  searching,
  pairing,
  connected,
}

class StatusCard extends StatelessWidget {
  final ConnectionStateType state;

  const StatusCard({
    super.key,
    this.state = ConnectionStateType.disconnected,
  });

  @override
  Widget build(BuildContext context) {
    Color color;
    IconData icon;
    String title;
    String subtitle;

    switch (state) {
      case ConnectionStateType.connected:
        color = const Color(0xFF39D353);
        icon = Icons.bluetooth_connected_rounded;
        title = "Connected";
        subtitle = "Charge Kavach is connected";
        break;

      case ConnectionStateType.searching:
        color = Colors.orangeAccent;
        icon = Icons.bluetooth_searching_rounded;
        title = "Searching...";
        subtitle = "Looking for nearby devices";
        break;

      case ConnectionStateType.pairing:
        color = Colors.lightBlueAccent;
        icon = Icons.sync_rounded;
        title = "Pairing...";
        subtitle = "Establishing secure connection";
        break;

      default:
        color = Colors.redAccent;
        icon = Icons.bluetooth_disabled_rounded;
        title = "Not Connected";
        subtitle = "Connect your Charge Kavach";
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF161B18),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: color.withValues(alpha: 0.35),
          width: 1.3,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.20),
            blurRadius: 20,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.15),
            ),
            child: Icon(
              icon,
              color: color,
              size: 32,
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Connection Status",
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          if (state == ConnectionStateType.connected)
            Icon(
              Icons.verified_rounded,
              color: color,
              size: 28,
            ),
        ],
      ),
    );
  }
}