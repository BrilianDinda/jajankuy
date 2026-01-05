import 'package:flutter/material.dart';
import 'package:flutter_application_1/Konsumen/Beranda/widgets/CepatSaji/HanaChicken/hanachicken.dart';
import 'package:google_fonts/google_fonts.dart';

class CepatSajiPage extends StatelessWidget {
  const CepatSajiPage({super.key});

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
        title: Text(
          "Cepat Saji",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ============= FILTER BUTTON =============
            Row(
              children: [
                _filterChip("Atur dari", isOn: true),
                const SizedBox(width: 8),
                _filterChip("Terlaris"),
                const SizedBox(width: 8),
                _filterChip("Terdekat"),
                const SizedBox(width: 8),
                _filterChip("Diskon %"),
              ],
            ),

            const SizedBox(height: 20),

            // ============= LIST RESTO =============
            _itemResto(
              "Hana Chicken",
              "Fried Chicken",
              "15 mins • 4.8 ⭐",
              Colors.orange,
              "Terlaris",
              img: "https://i.ibb.co/85zfCz2/ayam.png",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HanaChickenPage()),
                );
              },
            ),

            const SizedBox(height: 12),

            _itemResto(
              "Bamsu Restaurant",
              "Chicken Salad, Sandwich & Desserts",
              "35 mins • 4.1 ⭐",
              Colors.green,
              "Terdekat",
              img: "https://i.ibb.co/KbTQczC/bamsu.png",
            ),

            const SizedBox(height: 12),

            _itemResto(
              "Neighbor Milk",
              "Dairy Drinks & Smoothies",
              "25 mins • 4.1 ⭐",
              Colors.green,
              "Terlaris",
              img: "https://i.ibb.co/7zRYz1G/milk.png",
            ),

            const SizedBox(height: 20),

            // ============= LIHAT SEMUA =============
            Center(
              child: Container(
                width: 200,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.cyan.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    "Lihat semua",
                    style: GoogleFonts.poppins(
                      color: Colors.cyan.shade700,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ============= BANNER =============
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                "assets/images/mieayam.png",
                height: 140,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // ============= REKOMENDASI =============
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Rekomendasi Untuk kamu",
                    style: GoogleFonts.poppins(
                        fontSize: 16, fontWeight: FontWeight.w600)),
                Text("Lihat Semua",
                    style:
                        GoogleFonts.poppins(fontSize: 12, color: Colors.cyan)),
              ],
            ),

            const SizedBox(height: 15),

            _itemResto(
              "Nasi Padang Sederhana",
              "Best Tapas in Town",
              "35 mins • 4.1 ⭐",
              Colors.green,
              "Terlaris",
              img: "https://i.ibb.co/Hn30RHj/padang.png",
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================================
  //  WIDGET FILTER CHIP
  // =====================================================================
  Widget _filterChip(String label, {bool isOn = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isOn ? Colors.cyan.shade50 : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.cyan.shade200),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.cyan.shade700,
            ),
          ),
          if (isOn)
            const Icon(Icons.keyboard_arrow_down, size: 18, color: Colors.cyan),
        ],
      ),
    );
  }

  // =====================================================================
  //  WIDGET ITEM RESTO
  // =====================================================================
  Widget _itemResto(
    String name,
    String desc,
    String info,
    Color tagColor,
    String tag, {
    required String img,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: _buildImage(img),
          ),

          const SizedBox(width: 12),

          // Text Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: GoogleFonts.poppins(
                        fontSize: 15, fontWeight: FontWeight.w600)),
                Text(desc,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey,
                    )),
                const SizedBox(height: 4),
                Text(info,
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: Colors.black)),
                const SizedBox(height: 4),

                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: tagColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    tag,
                    style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: tagColor,
                        fontWeight: FontWeight.w600),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  // =====================================================================
  //  PEMILIH GAMBAR (ASSET ATAU NETWORK)
  // =====================================================================
  Widget _buildImage(String img) {
    if (img.startsWith("http")) {
      return Image.network(
        img,
        width: 65,
        height: 65,
        fit: BoxFit.cover,
      );
    } else {
      return Image.asset(
        img,
        width: 65,
        height: 65,
        fit: BoxFit.cover,
      );
    }
  }
}
