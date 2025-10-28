import 'package:flutter/material.dart';

class TopGainersSection extends StatelessWidget {
  const TopGainersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: isDark ? Colors.black : Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text("Top Gainers",
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black)),
          const SizedBox(height: 8),
          Text("Across India",
              style: TextStyle(
                  fontSize: 13,
                  color: isDark ? Colors.yellow : Colors.pinkAccent)),
          const SizedBox(height: 20),
          // Switch tabs
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E1E1E) : Colors.grey[200],
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: isDark ? Colors.yellow.shade700 : Colors.pinkAccent,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    alignment: Alignment.center,
                    child: Text('Localities',
                        style: TextStyle(
                            color: isDark ? Colors.black : Colors.white)),
                  ),
                ),
                Expanded(
                  child: Container(
                    alignment: Alignment.center,
                    child: Text('Societies',
                        style: TextStyle(
                            color: isDark ? Colors.white : Colors.black)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildGainerItem("Akuri Nagar", "4.9%", true, isDark),
          _buildGainerItem("Motilal Nagar", "25%", false, isDark),
          _buildGainerItem("Malvani", "9%", false, isDark),
          _buildGainerItem("Kumar Singh", "65%", false, isDark),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: isDark ? Colors.yellow.shade700 : Colors.pinkAccent,
              foregroundColor: isDark ? Colors.black : Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25)),
            ),
            child: const Text("View Trends"),
          ),
        ],
      ),
    );
  }

  Widget _buildGainerItem(
      String name, String percent, bool isRed, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          const CircleAvatar(radius: 16, backgroundColor: Colors.grey),
          const SizedBox(width: 12),
          Expanded(
              child: Text(name,
                  style: TextStyle(
                      fontSize: 14,
                      color: isDark ? Colors.white : Colors.black))),
          Text(percent,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isRed
                      ? Colors.redAccent
                      : (isDark ? Colors.yellow : Colors.green))),
        ],
      ),
    );
  }
}
