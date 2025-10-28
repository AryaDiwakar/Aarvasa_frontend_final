import 'package:flutter/material.dart';

class LocalitiesSection extends StatelessWidget {
  const LocalitiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final List<Map<String, dynamic>> localities = [
      {
        'title': 'Sky Dandelions',
        'subtitle': 'Apartment',
        'rating': '4.9',
        'location': 'Jakarta, Indonesia',
        'image': 'assets/images/bg.jpg',
      },
      {
        'title': 'Sky Dandelions',
        'subtitle': 'Apartment',
        'rating': '4.9',
        'location': 'Jakarta, Indonesia',
        'image': 'assets/images/bg.jpg',
      },
    ];

    return Container(
      color: isDark ? Colors.black : const Color(0xFFFFF6E6),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Emerging Localities",
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black)),
          const SizedBox(height: 16),
          SizedBox(
            height: 160,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: localities.length,
              separatorBuilder: (_, __) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                final item = localities[index];
                return Container(
                  width: 320,
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
                    border: isDark
                        ? Border.all(
                            color: Colors.yellow.shade700,
                            width: 1.5,
                          )
                        : null,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20),
                            bottomLeft: Radius.circular(20)),
                        child: Image.asset(item['image'],
                            width: 120, height: 160, fit: BoxFit.cover),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("${item['title']} Apartment",
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: isDark
                                          ? Colors.white
                                          : Colors.black)),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(Icons.star,
                                      size: 16, color: Colors.amber),
                                  const SizedBox(width: 4),
                                  Text(item['rating'],
                                      style: TextStyle(
                                          color: isDark
                                              ? Colors.yellow
                                              : Colors.black,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Icon(Icons.location_pin,
                                      size: 16,
                                      color: isDark
                                          ? Colors.yellow
                                          : Colors.deepPurple),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(item['location'],
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: isDark
                                                ? Colors.white70
                                                : Colors.black87)),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}