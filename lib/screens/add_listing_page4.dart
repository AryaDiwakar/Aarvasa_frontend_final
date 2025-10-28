import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'main_navigation_wrapper.dart';
import '../main.dart'; // ✅ Use ThemeProvider from main.dart

class AddListingPage4 extends StatefulWidget {
  @override
  State<AddListingPage4> createState() => _AddListingPage4State();
}

class _AddListingPage4State extends State<AddListingPage4> {
  final TextEditingController sellPriceController = TextEditingController();
  final TextEditingController rentPriceController = TextEditingController();

  String rentType = "Monthly"; // default

  int bedRooms = 2;
  int bathRooms = 2;
  int balconies = 2;

  @override
  void dispose() {
    sellPriceController.dispose();
    rentPriceController.dispose();
    super.dispose();
  }

  void _submitListing() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Success"),
        content: const Text("Listing Submitted Successfully!"),
        actions: [
          TextButton(
            child: const Text("OK"),
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                    builder: (_) => const MainNavigationWrapper()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget buildPriceField(
      String label, TextEditingController controller, bool isDark) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: TextStyle(color: isDark ? Colors.white : Colors.black),
      decoration: InputDecoration(
        prefixText: "₹ ",
        prefixStyle: TextStyle(
          color: isDark ? Colors.white70 : Colors.black87,
          fontWeight: FontWeight.w600,
        ),
        hintText: label,
        hintStyle: TextStyle(
          color: isDark ? Colors.white54 : Colors.grey.shade500,
        ),
        filled: true,
        fillColor: isDark ? const Color(0xFF2C2C2C) : Colors.grey[100],
        contentPadding:
            const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget buildCounterRow(
    String label,
    int value,
    VoidCallback onAdd,
    VoidCallback onRemove,
    bool isDark,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.remove_circle_outline,
              color: value > 0
                  ? (isDark ? Colors.white70 : Colors.black87)
                  : Colors.grey,
            ),
            onPressed: value > 0 ? onRemove : null,
          ),
          Text(
            value.toString(),
            style: TextStyle(
              fontSize: 16,
              color: isDark ? Colors.white : Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.add_circle_outline,
              color: isDark ? Colors.white70 : Colors.black87,
            ),
            onPressed: onAdd,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.themeMode == ThemeMode.dark; // ✅ FIX

    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Listing"),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF912C54), Color(0xFFD05A7F)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: ListView(
                children: [
                  Text(
                    "Almost Finish, complete the listing",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 20),

                  /// Sell Price
                  buildPriceField("Sell Price", sellPriceController, isDark),
                  const SizedBox(height: 16),

                  /// Rent Price
                  buildPriceField("Rent Price", rentPriceController, isDark),
                  const SizedBox(height: 16),

                  /// Monthly / Yearly Toggle
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF2C2C2C) : Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => rentType = "Monthly"),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: rentType == "Monthly"
                                    ? const Color(0xFFD05A7F)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Text(
                                  "Monthly",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: rentType == "Monthly"
                                        ? Colors.white
                                        : (isDark
                                            ? Colors.white70
                                            : Colors.black87),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => rentType = "Yearly"),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: rentType == "Yearly"
                                    ? const Color(0xFFD05A7F)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Text(
                                  "Yearly",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: rentType == "Yearly"
                                        ? Colors.white
                                        : (isDark
                                            ? Colors.white70
                                            : Colors.black87),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                  Text(
                    "Property Features",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),

                  buildCounterRow(
                    "Bed Room",
                    bedRooms,
                    () => setState(() => bedRooms++),
                    () => setState(() => bedRooms--),
                    isDark,
                  ),
                  buildCounterRow(
                    "Bath Room",
                    bathRooms,
                    () => setState(() => bathRooms++),
                    () => setState(() => bathRooms--),
                    isDark,
                  ),
                  buildCounterRow(
                    "Balcony",
                    balconies,
                    () => setState(() => balconies++),
                    () => setState(() => balconies--),
                    isDark,
                  ),

                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _submitListing,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF912C54),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        "Finish",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
