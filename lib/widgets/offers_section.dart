import 'package:flutter/material.dart';

class OffersSection extends StatelessWidget {
  const OffersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final List<Map<String, String>> offers = [
      {
        'image': 'assets/images/o1.jpg',
        'title': 'Sky Dandelions',
        'location': 'Anna nagar, Thirumangalam',
        'price': '',
        'valid': '',
      },
      {
        'image': 'assets/images/o2.jpg',
        'title': 'Well Furnished Apartment',
        'location': '100 Smart Street, LA, Chennai',
        'price': '\$ 1.59 - 2.50 Cr',
        'valid': '10 March',
      },
      {
        'image': 'assets/images/o3.jpg',
        'title': 'Embassy Groups',
        'location': 'CG nagar colony',
        'price': '\$ 1.9 - 2.0 Cr',
        'valid': '12 April',
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.black : const Color(0xFFFDF3DF),
        borderRadius: const BorderRadius.only(topRight: Radius.circular(48)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Offers',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Existing offers for you',
            style: TextStyle(
              fontSize: 14,
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 250,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: offers.length,
              separatorBuilder: (_, __) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                final item = offers[index];
                return OfferCard(
                  image: item['image']!,
                  title: item['title']!,
                  location: item['location']!,
                  price: item['price']!,
                  validTill: item['valid']!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class OfferCard extends StatelessWidget {
  final String image, title, location, price, validTill;
  const OfferCard({
    super.key,
    required this.image,
    required this.title,
    required this.location,
    required this.price,
    required this.validTill,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
        border: isDark
            ? Border.all(
                color: Colors.yellow.shade700,
                width: 1.5,
              )
            : null,
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(2, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.asset(image,
                    height: 120, width: 220, fit: BoxFit.cover),
              ),
              const Positioned(
                top: 10,
                right: 10,
                child: Icon(Icons.favorite_border,
                    color: Colors.deepPurpleAccent),
              ),
            ],
          ),
          // Text section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black)),
                const SizedBox(height: 4),
                Text(location,
                    style: TextStyle(
                        fontSize: 12,
                        color: isDark ? Colors.white70 : Colors.black54)),
                const SizedBox(height: 8),
                if (price.isNotEmpty)
                  Text(price,
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: isDark ? Colors.yellow : Colors.black)),
                if (validTill.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 6.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Valid Till',
                            style: TextStyle(
                                fontSize: 12,
                                color: isDark
                                    ? Colors.white60
                                    : Colors.black38)),
                        Text(validTill,
                            style: TextStyle(
                                fontSize: 12,
                                color: isDark
                                    ? Colors.white70
                                    : Colors.black54)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}