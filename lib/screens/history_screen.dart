import 'package:flutter/material.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final List<Map<String, dynamic>> history = [
    {
      "date": "08 Jul 2026",
      "time": "09:30 AM",
      "duration": "00:45",
      "energy": "1.25 kWh",
      "cost": "₹10.63",
    },
    {
      "date": "07 Jul 2026",
      "time": "06:15 PM",
      "duration": "01:10",
      "energy": "2.40 kWh",
      "cost": "₹20.40",
    },
    {
      "date": "06 Jul 2026",
      "time": "08:10 AM",
      "duration": "00:30",
      "energy": "0.90 kWh",
      "cost": "₹7.65",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0D1B12),

      appBar: AppBar(
        backgroundColor: const Color(0xff123524),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Charging History",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),

      body: history.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.history_toggle_off,
                    size: 80,
                    color: Colors.white38,
                  ),
                  SizedBox(height: 15),
                  Text(
                    "No Charging History Available",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: history.length,
              itemBuilder: (context, index) {
                final item = history[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 18),

                  decoration: BoxDecoration(
                    color: const Color(0xff1B4332),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(.15),
                        blurRadius: 10,
                      )
                    ],
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(16),

                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.greenAccent,
                              child: Text(
                                "${index + 1}",
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item["date"],
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 3),

                                  Text(
                                    item["time"],
                                    style: const TextStyle(
                                      color: Colors.white60,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const Icon(
                              Icons.history,
                              color: Colors.greenAccent,
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),

                        const Divider(color: Colors.white24),

                        infoTile(
                          Icons.timer,
                          Colors.orangeAccent,
                          "Duration",
                          item["duration"],
                        ),

                        infoTile(
                          Icons.bolt,
                          Colors.amber,
                          "Energy",
                          item["energy"],
                        ),

                        infoTile(
                          Icons.currency_rupee,
                          Colors.lightGreenAccent,
                          "Cost",
                          item["cost"],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.redAccent,
        icon: const Icon(Icons.delete),
        label: const Text("Clear"),

        onPressed: () {
          setState(() {
            history.clear();
          });

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Charging history cleared successfully"),
              backgroundColor: Colors.redAccent,
            ),
          );
        },
      ),
    );
  }

  Widget infoTile(
    IconData icon,
    Color color,
    String title,
    String value,
  ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,

      leading: CircleAvatar(
        backgroundColor: color.withOpacity(.2),
        child: Icon(
          icon,
          color: color,
        ),
      ),

      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
        ),
      ),

      trailing: Text(
        value,
        style: const TextStyle(
          color: Colors.greenAccent,
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }
}