import 'package:flutter/material.dart';
import '../widgets/custom_bottom_nav.dart';
import 'main_navigation_wrapper.dart';

class AILandingPage extends StatefulWidget {
  const AILandingPage({Key? key}) : super(key: key);

  @override
  State<AILandingPage> createState() => _AILandingPageState();
}

class _AILandingPageState extends State<AILandingPage> {
  int currentIndex = 0;
  final List<String> recentSearches = ['4BHK Flats', 'Villas', 'Apartments'];

  void _handleNavigation(int index) {
    setState(() => currentIndex = index);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => MainNavigationWrapper(initialIndex: index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBody: true,
      bottomNavigationBar: CustomBottomNav(
        currentIndex: currentIndex,
        onTap: _handleNavigation,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [const Color(0xFF000000), const Color(0xFF1C1C1C)]
                : [const Color(0xFFFDFDFD), const Color(0xFFEDEDED)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting and profile
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good Morning,',
                      style: TextStyle(
                        color: isDark ? Colors.white70 : Colors.black54,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Siri',
                      style: TextStyle(
                        color: isDark ? Colors.amber : Colors.black,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const CircleAvatar(
                  radius: 24,
                  backgroundImage: AssetImage('assets/profile.jpg'),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Search bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isDark ? Colors.white12 : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextField(
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
                decoration: InputDecoration(
                  hintText: 'Search...',
                  hintStyle: TextStyle(
                    color: isDark ? Colors.white54 : Colors.black45,
                  ),
                  border: InputBorder.none,
                  icon: Icon(Icons.search,
                      color: isDark ? Colors.white54 : Colors.black45),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Recent searches
            Wrap(
              spacing: 10,
              children: recentSearches
                  .map(
                    (search) => Chip(
                      label: Text(search),
                      backgroundColor:
                          isDark ? Colors.white12 : Colors.grey.shade300,
                      labelStyle: TextStyle(
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 30),

            // AI Feature cards
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 3 / 4,
                children: [
                  _buildFeatureCard(
                    title: 'Engage in\nconversation\nwith AI.',
                    icon: Icons.chat_bubble_outline,
                    isDark: isDark,
                    onTap: () => Navigator.pushNamed(context, '/ai-chat'),
                  ),
                  _buildFeatureCard(
                    title: 'Content-\nBased\nFiltering',
                    icon: Icons.filter_alt_outlined,
                    isDark: isDark,
                    onTap: () => Navigator.pushNamed(context, '/content-filter'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? Colors.black54 : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark ? Colors.amber.withOpacity(0.5) : Colors.grey.shade300,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: isDark ? Colors.white : Colors.black, size: 28),
            const Spacer(),
            Text(
              title,
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 16,
                height: 1.3,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            Align(
              alignment: Alignment.bottomRight,
              child: Icon(Icons.open_in_new,
                  color: isDark ? Colors.white70 : Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
