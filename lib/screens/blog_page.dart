import 'package:flutter/material.dart';

class BlogPage extends StatelessWidget {
  const BlogPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back, color: theme.iconTheme.color),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      'Blog Page',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 48), // for centering
              ],
            ),

            const SizedBox(height: 16),

            _featuredBlogCard(context),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(child: _smallBlogCard(context)),
                const SizedBox(width: 12),
                Expanded(child: _smallBlogCard(context)),
              ],
            ),

            const SizedBox(height: 16),

            // blog list cards
            _blogListCard(context),
            _blogListCard(context),
            _blogListCard(context),

            const SizedBox(height: 18),

            // ← new yellow accent section added below blogs
            _accentSection(context),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _featuredBlogCard(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        alignment: Alignment.bottomLeft,
        children: [
          Image.asset('assets/p1.png', height: 180, width: double.infinity, fit: BoxFit.cover),
          Container(
            height: 180,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black.withOpacity(0.1), Colors.black.withOpacity(0.7)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Development of the week",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 4),
                Text(
                  "Empower the house as Next Experience",
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _smallBlogCard(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        alignment: Alignment.bottomLeft,
        children: [
          Image.asset('assets/p2.png', height: 120, width: double.infinity, fit: BoxFit.cover),
          Container(
            height: 120,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black.withOpacity(0.05), Colors.black.withOpacity(0.6)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              "Development of the week",
              style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _blogListCard(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          if (theme.brightness == Brightness.light)
            const BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset('assets/p3.png', height: 180, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Places in Abu Dhabi with the most scenic views",
                  style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text("5 min read", style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey)),
                    const SizedBox(width: 12),
                    Text("Published 27 Feb, 2025", style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey)),
                    const Spacer(),
                    Icon(Icons.favorite_border, size: 20, color: theme.iconTheme.color?.withOpacity(0.6)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // NEW: yellow accent section below blogs
  Widget _accentSection(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Gradient accentGradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: isDark
          ? [const Color(0xFF2B2B2B), const Color(0xFFFFD54F)] // dark: grey -> yellow
          : [const Color(0xFFEFEFEF), const Color(0xFFB9005B)], // light: grey -> pink/magenta
    );

    final Color textColor = isDark ? Colors.black : Colors.white;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: accentGradient,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // left text block
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Editor's Picks",
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Curated articles and developments you shouldn't miss",
                  style: theme.textTheme.bodySmall?.copyWith(color: textColor.withOpacity(0.9)),
                ),
              ],
            ),
          ),

          // right CTA button (subtle)
          ElevatedButton(
            onPressed: () {
              // hook an action here if you want
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isDark ? Colors.black.withOpacity(0.12) : Colors.white24,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              elevation: 0,
            ),
            child: Text(
              "Explore",
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
