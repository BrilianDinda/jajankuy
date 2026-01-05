import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PesananPage extends StatelessWidget {
  const PesananPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // ✅ Status
            const Icon(Icons.check_circle, color: Colors.blue, size: 28),
            const SizedBox(height: 8),

            Text(
              "Orderan Diterima",
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 16),

            // ✅ Judul
            Text(
              "Konfirmasi pesanan",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 30),

            // ✅ Icon Tengah
            Container(
              width: 90,
              height: 90,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFE3F2FD),
              ),
              child: const Icon(
                Icons.search,
                color: Colors.blue,
                size: 40,
              ),
            ),

            const SizedBox(height: 30),

            // ✅ Step Progress
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _stepItem(
                  icon: Icons.shopping_cart_outlined,
                  title: "Konfirmasi\npesanan",
                  isActive: true,
                ),
                _stepLine(isActive: true),
                _stepItem(
                  icon: Icons.restaurant_menu,
                  title: "Siapkan\nmakanan",
                  isActive: false,
                ),
                _stepLine(isActive: false),
                _stepItem(
                  icon: Icons.location_on_outlined,
                  title: "Makanan\nsudah jadi",
                  isActive: false,
                ),
              ],
            ),

            const SizedBox(height: 40),

            // ✅ Button Butuh bantuan
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.cyan,
                  side: const BorderSide(color: Colors.cyan),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {},
                child: Text(
                  "Butuh bantuan?",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ✅ Batalkan
            TextButton(
              onPressed: () {},
              child: Text(
                "Batalkan",
                style: GoogleFonts.poppins(
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===================== WIDGET STEP =====================

  Widget _stepItem({
    required IconData icon,
    required String title,
    required bool isActive,
  }) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? Colors.cyan : Colors.grey.shade300,
          ),
          child: Icon(
            icon,
            color: isActive ? Colors.white : Colors.grey,
            size: 20,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 11,
            color: isActive ? Colors.cyan : Colors.grey,
          ),
        )
      ],
    );
  }

  Widget _stepLine({required bool isActive}) {
    return Container(
      width: 40,
      height: 2,
      color: isActive ? Colors.cyan : Colors.grey.shade300,
    );
  }
}
