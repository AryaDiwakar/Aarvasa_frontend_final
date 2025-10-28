import 'package:flutter/material.dart';

class ContentFilteringPage extends StatefulWidget {
  const ContentFilteringPage({Key? key}) : super(key: key);

  @override
  State<ContentFilteringPage> createState() => _ContentFilteringPageState();
}

class _ContentFilteringPageState extends State<ContentFilteringPage> {
  List<String> selectedCities = [];
  List<String> selectedTypes = [];
  String selectedBedroom = '';
  double budget = 35;

  final List<String> cities = ['Chennai', 'Pune', 'Mumbai', 'Bangalore', 'Hyderabad'];
  final List<String> types = ['Flats', 'PG', 'Villa', 'Apartments', 'Builder Floor'];
  final List<String> bedrooms = ['1BHK', '2BHK', '3BHK', '4BHK'];

  Widget _buildChip(String label, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? Colors.white24 : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? Colors.amber : Colors.white24,
            width: 1.2,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with divider
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 12),
              child: Text(
                'Filters',
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Divider(color: Colors.white24, thickness: 1, indent: 20, endIndent: 20),

            // Cities
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              child: Text('Cities',
                  style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
            ),
            Wrap(
              children: cities.map((city) {
                return _buildChip(
                  city,
                  selectedCities.contains(city),
                  () {
                    setState(() {
                      selectedCities.contains(city)
                          ? selectedCities.remove(city)
                          : selectedCities.add(city);
                    });
                  },
                );
              }).toList(),
            ),

            // Types
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              child: Text('Types',
                  style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
            ),
            Wrap(
              children: types.map((type) {
                return _buildChip(
                  type,
                  selectedTypes.contains(type),
                  () {
                    setState(() {
                      selectedTypes.contains(type)
                          ? selectedTypes.remove(type)
                          : selectedTypes.add(type);
                    });
                  },
                );
              }).toList(),
            ),

            // Bedrooms
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              child: Text('No of Bedrooms',
                  style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
            ),
            Wrap(
              children: bedrooms.map((bedroom) {
                return _buildChip(
                  bedroom,
                  selectedBedroom == bedroom,
                  () {
                    setState(() {
                      selectedBedroom = bedroom;
                    });
                  },
                );
              }).toList(),
            ),

            // Budget
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text('Budget',
                  style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
            ),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: Colors.white,
                inactiveTrackColor: Colors.white24,
                thumbColor: const Color(0xFF7A183A),
                overlayColor: Colors.pinkAccent.withOpacity(0.2),
                valueIndicatorColor: Colors.white,
              ),
              child: Slider(
                value: budget,
                min: 5,
                max: 60,
                divisions: 55,
                label: '${budget.toStringAsFixed(0)}L',
                onChanged: (value) {
                  setState(() {
                    budget = value;
                  });
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                '${budget.toStringAsFixed(0)}L',
                style: const TextStyle(color: Colors.white, fontSize: 15),
              ),
            ),

            const Spacer(),

            // Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        backgroundColor: const Color(0xFF7A183A),
                      ),
                      child: const Text('Apply Filters',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.amber, width: 1.2),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Cancel',
                          style: TextStyle(color: Colors.amber, fontWeight: FontWeight.w600)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
