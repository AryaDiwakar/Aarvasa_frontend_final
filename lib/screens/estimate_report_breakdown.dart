import 'package:flutter/material.dart';

class EstimateReportBreakdownPage extends StatelessWidget {
  const EstimateReportBreakdownPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFFE03D71),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.yellow),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Estimate Report Breakdown",
          style: TextStyle(color: Colors.yellow, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Property Card
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.asset("assets/p1.png", height: 180, width: double.infinity, fit: BoxFit.cover),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Turtle Bay", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text("142 East 49th Street, 2C", style: TextStyle(color: Colors.grey)),
                        SizedBox(height: 4),
                        Text("2 BA | 2 BD | 1 HB", style: TextStyle(color: Colors.grey)),
                        SizedBox(height: 6),
                        Text("Estimated cost: ₹7,395", style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Report Metadata
            const Text(
              "Estimate for: 2 BHK Flat - Gachibowli\n"
              "Prepared on: 22 June 2025\n"
              "Client Name: John\n"
              "Prepared by: Aarvasa Estimation Team",
              style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 16),

            // Table
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Table(
                border: TableBorder.all(color: Colors.black26),
                columnWidths: const {
                  0: FlexColumnWidth(2),
                  1: FlexColumnWidth(1),
                  2: FlexColumnWidth(1.5),
                  3: FlexColumnWidth(1.5),
                },
                children: const [
                  TableRow(
                    decoration: BoxDecoration(color: Color(0xFFECECEC)),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text("Item", style: TextStyle(fontWeight: FontWeight.bold))),
                      Padding(padding: EdgeInsets.all(8), child: Text("Qty", textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text("Unit Cost", textAlign: TextAlign.center)),
                      Padding(padding: EdgeInsets.all(8), child: Text("Total Cost", textAlign: TextAlign.center)),
                    ],
                  ),
                  TableRow(children: [
                    Padding(padding: EdgeInsets.all(8), child: Text("Base Property Price")),
                    Padding(padding: EdgeInsets.all(8), child: Text("1", textAlign: TextAlign.center)),
                    Padding(padding: EdgeInsets.all(8), child: Text("₹62,00,000", textAlign: TextAlign.right)),
                    Padding(padding: EdgeInsets.all(8), child: Text("₹62,00,000", textAlign: TextAlign.right)),
                  ]),
                  TableRow(children: [
                    Padding(padding: EdgeInsets.all(8), child: Text("Interior (basic)")),
                    Padding(padding: EdgeInsets.all(8), child: Text("1", textAlign: TextAlign.center)),
                    Padding(padding: EdgeInsets.all(8), child: Text("₹2,00,000", textAlign: TextAlign.right)),
                    Padding(padding: EdgeInsets.all(8), child: Text("₹2,00,000", textAlign: TextAlign.right)),
                  ]),
                  TableRow(children: [
                    Padding(padding: EdgeInsets.all(8), child: Text("Registration Charges")),
                    Padding(padding: EdgeInsets.all(8), child: Text("1", textAlign: TextAlign.center)),
                    Padding(padding: EdgeInsets.all(8), child: Text("₹60,000", textAlign: TextAlign.right)),
                    Padding(padding: EdgeInsets.all(8), child: Text("₹60,000", textAlign: TextAlign.right)),
                  ]),
                  TableRow(children: [
                    Padding(padding: EdgeInsets.all(8), child: Text("GST (5%)")),
                    Padding(padding: EdgeInsets.all(8), child: Text("1", textAlign: TextAlign.center)),
                    Padding(padding: EdgeInsets.all(8), child: Text("₹3,00,000", textAlign: TextAlign.right)),
                    Padding(padding: EdgeInsets.all(8), child: Text("₹3,00,000", textAlign: TextAlign.right)),
                  ]),
                  TableRow(
                    decoration: BoxDecoration(color: Color(0xFFFFF3CD)),
                    children: [
                      Padding(padding: EdgeInsets.all(8), child: Text("TOTAL", style: TextStyle(fontWeight: FontWeight.bold))),
                      SizedBox(),
                      SizedBox(),
                      Padding(
                        padding: EdgeInsets.all(8),
                        child: Text("₹67,60,000",
                            textAlign: TextAlign.right,
                            style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFD32F2F))),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Action Buttons
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _actionButton(Icons.picture_as_pdf, "Download Pdf"),
                _actionButton(Icons.print, "Print"),
                _actionButton(Icons.edit, "Request Edit"),
                _actionButton(Icons.email, "Send via Email"),
              ],
            ),
            const SizedBox(height: 20),

            // Request New Estimate
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE03D71),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {},
                child: const Text("Request New Estimate", style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionButton(IconData icon, String label) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFE03D71),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onPressed: () {},
      icon: Icon(icon, size: 18),
      label: Text(label, style: const TextStyle(fontSize: 14)),
    );
  }
}
