import 'package:flutter/material.dart';

class YourActivityPage extends StatefulWidget {
  const YourActivityPage({super.key});

  @override
  State<YourActivityPage> createState() => _YourActivityPageState();
}

class _YourActivityPageState extends State<YourActivityPage> {
  String selectedTab = 'Recent Searches';

  Widget buildTab(BuildContext context, String label) {
    final isSelected = selectedTab == label;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = label;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark ? const Color(0xFFD4AF37) : const Color(0xFFF4D5DF))
              : Colors.transparent,
          border: Border.all(
            color: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected
                ? (isDark ? Colors.black : Colors.black87)
                : (isDark ? Colors.white70 : Colors.black87),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget buildDateSection(BuildContext context, String date, List<String> items) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text(
          date,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: isDark ? const Color(0xFFD4AF37) : Colors.black,
          ),
        ),
        const SizedBox(height: 10),
        ...items.map((item) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey.shade900 : Colors.white,
                border: Border.all(
                  color: isDark ? Colors.grey.shade700 : Colors.grey.shade400,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.apartment,
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      item,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark ? Colors.white70 : Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final recentItemsToday = [
      'Residential Properties for rent in Tambaram',
    ];
    final recentItemsFeb17 = [
      'Residential Properties for buy in Chennai',
    ];
    final recentItemsFeb6 = [
      'Residential Properties for buy in Chennai',
      'Residential Properties for buy in Chennai',
      'Residential Properties for buy in Chennai',
      'Residential Properties for buy in Chennai',
    ];

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: isDark ? Colors.black : Colors.white,
        title: Row(
          children: [
            IconButton(
              icon: Icon(
                Icons.arrow_back_ios,
                color: isDark ? Colors.white : Colors.black,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            const SizedBox(width: 8),
            Text(
              'Your Activity',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            )
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: ListView(
          children: [
            const SizedBox(height: 10),
            Row(
              children: [
                buildTab(context, 'Recent Searches'),
                buildTab(context, 'Viewed'),
                buildTab(context, 'Contacted'),
              ],
            ),
            const SizedBox(height: 20),
            buildDateSection(context, 'Today', recentItemsToday),
            buildDateSection(context, '17 Feb 2025', recentItemsFeb17),
            buildDateSection(context, '06 Feb 2025', recentItemsFeb6),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
