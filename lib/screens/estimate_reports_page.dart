import 'package:flutter/material.dart';
import 'estimate_report_breakdown.dart'; // Import breakdown page

class EstimateReportsPage extends StatelessWidget {
  const EstimateReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? Colors.black : const Color(0xFFF9F9F9),
      bottomNavigationBar: _buildBottomNavigationBar(isDark),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, isDark),
            _buildSearchBar(isDark),
            _buildReportList(context, isDark),
          ],
        ),
      ),
    );
  }

  // ---------------- HEADER ----------------
  Widget _buildHeader(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF7A1249), const Color(0xFF7A1249)]
              : [const Color(0xFFE03D71), const Color(0xFFE87C8C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Estimate Reports',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  'Get detailed cost estimates and service\nbreakdowns for your selected properties.',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- SEARCH BAR ----------------
  Widget _buildSearchBar(bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: isDark
              ? []
              : [const BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Row(
          children: [
            const Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search by Property/location',
                  border: InputBorder.none,
                ),
              ),
            ),
            Icon(Icons.person,
                color: isDark ? Colors.white70 : Colors.black87),
          ],
        ),
      ),
    );
  }

  // ---------------- REPORT LIST ----------------
  Widget _buildReportList(BuildContext context, bool isDark) {
    return Expanded(
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EstimateReportBreakdownPage(),
                ),
              );
            },
            child: _buildReportCard(isDark),
          ),
        ],
      ),
    );
  }

  Widget _buildReportCard(bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: isDark
            ? []
            : [const BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: Image.asset('assets/home_pg.jpg', fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Turtle Bay',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black)),
                Text('142 East 49th Street, 2C',
                    style: TextStyle(
                        color: isDark ? Colors.white70 : Colors.black87)),
                Text('2 BA | 2 BD | 1 HB',
                    style: TextStyle(
                        color: isDark ? Colors.white70 : Colors.black87)),
                const SizedBox(height: 4),
                Text('Estimated cost: \$ 7,395',
                    style: TextStyle(
                        color: isDark ? Colors.white : Colors.black)),
                Text('Status: Pending',
                    style: TextStyle(
                        color: isDark ? Colors.white70 : Colors.black87)),
                Row(
                  children: [
                    Text('Download PDF ',
                        style: TextStyle(
                            color: isDark ? Colors.white70 : Colors.black87)),
                    Icon(Icons.picture_as_pdf,
                        size: 16,
                        color: isDark ? Colors.white70 : Colors.black87),
                    const SizedBox(width: 8),
                    Text('Refresh 🔃',
                        style: TextStyle(
                            color: isDark ? Colors.white70 : Colors.black87)),
                    const SizedBox(width: 8),
                    Text('Delete 🗑️',
                        style: TextStyle(
                            color: isDark ? Colors.white70 : Colors.black87)),
                  ],
                ),
              ],
            ),
          ),

          // Dropdowns
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildFilterDropdown('Date', isDark),
                _buildFilterDropdown('Status', isDark),
                _buildFilterDropdown('Sort by', isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- FILTER DROPDOWNS ----------------
  Widget _buildFilterDropdown(String value, bool isDark) {
    return DropdownButton<String>(
      value: value,
      dropdownColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      style: TextStyle(color: isDark ? Colors.white : Colors.black),
      items: [
        DropdownMenuItem(value: value, child: Text(value)),
      ],
      onChanged: (_) {},
    );
  }

  // ---------------- BOTTOM NAV ----------------
  Widget _buildBottomNavigationBar(bool isDark) {
    return BottomNavigationBar(
      backgroundColor: const Color(0xFF7A1249),
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white54,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: ''),
      ],
    );
  }
}
