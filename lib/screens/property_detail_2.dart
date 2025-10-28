import 'package:flutter/material.dart';

class PropertyDetail2 extends StatelessWidget {
  const PropertyDetail2({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          Image.asset('assets/p1.png', fit: BoxFit.cover, height: double.infinity),

          // 🔙 Back button with navigation
          Positioned(
            top: 60,
            left: 16,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),

          DraggableScrollableSheet(
            initialChildSize: 0.55,
            minChildSize: 0.55,
            maxChildSize: 0.95,
            builder: (context, controller) => Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? Colors.black : Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
              ),
              child: ListView(
                controller: controller,
                children: [
                  const Center(child: Icon(Icons.keyboard_arrow_down, color: Colors.grey)),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'INR 1,933,761 Yearly',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                      const Chip(
                        label: Text("✔ Verified", style: TextStyle(color: Colors.white)),
                        backgroundColor: Colors.green,
                      )
                    ],
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      const Icon(Icons.bed, color: Colors.grey),
                      const SizedBox(width: 5),
                      Text('2', style: TextStyle(color: isDark ? Colors.white70 : Colors.black)),
                      const SizedBox(width: 10),
                      const Icon(Icons.bathtub, color: Colors.grey),
                      const SizedBox(width: 5),
                      Text('2', style: TextStyle(color: isDark ? Colors.white70 : Colors.black)),
                      const SizedBox(width: 10),
                      const Icon(Icons.square_foot, color: Colors.grey),
                      const SizedBox(width: 5),
                      Text('1,012 sqft', style: TextStyle(color: isDark ? Colors.white70 : Colors.black)),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.grey),
                      const SizedBox(width: 5),
                      Text('The Gardens Building, India',
                          style: TextStyle(color: isDark ? Colors.white70 : Colors.black)),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 10,
                    children: [
                      ElevatedButton(onPressed: () {}, child: const Text('View on Map')),
                      OutlinedButton(onPressed: () {}, child: const Text('30 places Nearby')),
                      OutlinedButton(onPressed: () {}, child: const Text('Beach')),
                      OutlinedButton(onPressed: () {}, child: const Text('Parks')),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Text(
                    '1 Month Free - Green Community - Pets Friendly - New building\n'
                    'Introducing your Private Garden Beach House\n'
                    'Introducing your Private Garden Beach House\n'
                    'Introducing your Private Garden Beach House\n'
                    'Introducing your...',
                    style: TextStyle(height: 1.5, color: isDark ? Colors.white70 : Colors.black),
                  ),
                  Text(
                    'Read More...',
                    style: TextStyle(color: Colors.pink),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    'Property Details:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Row(children: [
                    Expanded(child: Text('Type', style: TextStyle(color: isDark ? Colors.white70 : Colors.black))),
                    Text(': Apartment', style: TextStyle(color: isDark ? Colors.white : Colors.black)),
                  ]),
                  Row(children: [
                    Expanded(child: Text('Purpose', style: TextStyle(color: isDark ? Colors.white70 : Colors.black))),
                    Text(': For Rent', style: TextStyle(color: isDark ? Colors.white : Colors.black)),
                  ]),
                  Row(children: [
                    Expanded(child: Text('Furnishing', style: TextStyle(color: isDark ? Colors.white70 : Colors.black))),
                    Text(': Semifurnished', style: TextStyle(color: isDark ? Colors.white : Colors.black)),
                  ]),
                  Row(children: [
                    Expanded(child: Text('Added on', style: TextStyle(color: isDark ? Colors.white70 : Colors.black))),
                    Text(': 02 February,2025', style: TextStyle(color: isDark ? Colors.white : Colors.black)),
                  ]),

                  const SizedBox(height: 20),
                  const Center(child: Icon(Icons.more_horiz, color: Colors.grey)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
