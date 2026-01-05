import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class IsiSaldoAnakPage extends StatefulWidget {
  const IsiSaldoAnakPage({super.key});

  @override
  State<IsiSaldoAnakPage> createState() => _IsiSaldoAnakPageState();
}

class _IsiSaldoAnakPageState extends State<IsiSaldoAnakPage> {
  int selectedAmount = 0;
  int saldoPribadi = 500000;

  final List<int> quickAmounts = [50000, 100000, 200000, 500000];

  @override
  Widget build(BuildContext context) {
    int sisaSaldo = saldoPribadi - selectedAmount;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Isi Ulang Saldo Anak",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.help_outline, color: Colors.black),
          )
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔹 Card Saldo Pribadi
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.cyan),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Saldo Pribadi Anda",
                      style: GoogleFonts.poppins(fontSize: 14)),
                  const SizedBox(height: 6),
                  Text(
                    "Rp ${saldoPribadi.toString()}",
                    style: GoogleFonts.poppins(
                        fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Dana akan di transfer dari saldo pribadi anda ke saldo anak",
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // 🔹 Jumlah Transfer
            Text("Jumlah Transfer",
                style: GoogleFonts.poppins(
                    fontSize: 15, fontWeight: FontWeight.w600)),

            const SizedBox(height: 8),

            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.cyan),
              ),
              child: Text(
                selectedAmount == 0 ? "Rp0" : "Rp $selectedAmount",
                style: GoogleFonts.poppins(
                    fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),

            const SizedBox(height: 12),

            // 🔹 Quick Amount Chip
            Wrap(
              spacing: 8,
              children: List.generate(
                quickAmounts.length,
                (index) => GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedAmount = quickAmounts[index];
                    });
                  },
                  child: Chip(
                    label: Text("Rp ${quickAmounts[index]}"),
                    backgroundColor: selectedAmount == quickAmounts[index]
                        ? Colors.cyan.shade100
                        : Colors.grey.shade200,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Ringkasan Transfer
            Text("Ringkasan Transfer",
                style: GoogleFonts.poppins(
                    fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.cyan.shade50,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  _summaryRow("Dari: Saldo Pribadi", "Rp $saldoPribadi"),
                  const SizedBox(height: 8),
                  _summaryRow("Ke: Saldo Anak", "+Rp $selectedAmount"),
                  const Divider(height: 20),
                  _summaryRow("Sisa saldo pribadi", "Rp $sisaSaldo"),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Center(
              child: Text(
                "Minimal transfer Rp 10.000",
                style: GoogleFonts.poppins(
                    fontSize: 12, color: Colors.grey),
              ),
            ),

            const SizedBox(height: 30),

            // 🔹 Button Transfer
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  if (selectedAmount >= 10000) {
                    Navigator.pop(context, selectedAmount);
                  }
                },
                child: Text(
                  "Transfer ke Anak",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String left, String right) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(left, style: GoogleFonts.poppins(fontSize: 13)),
        Text(right,
            style:
                GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
