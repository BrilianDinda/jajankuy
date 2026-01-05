import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnakPage extends StatelessWidget {
  const AnakPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // 🔹 Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  CircleAvatar(
                    radius: 18,
                    backgroundImage: AssetImage("assets/profile.jpg"),
                  ),
                  Icon(Icons.notifications_none, size: 26),
                ],
              ),

              const SizedBox(height: 16),

              // 🔹 Card Anak
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.cyan.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Foto + Nama
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 24,
                          backgroundImage: AssetImage("assets/child.jpg"),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Ahmad Fauzi",
                              style: GoogleFonts.poppins(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            Text(
                              "Kelas 8A - SMPN 1 Jakarta",
                              style: GoogleFonts.poppins(
                                  fontSize: 12, color: Colors.grey[700]),
                            ),
                          ],
                        )
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Saldo
                    Text("Saldo Saat Ini",
                        style: GoogleFonts.poppins(fontSize: 12)),
                    const SizedBox(height: 4),
                    Text(
                      "Rp 45.000",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Pengeluaran & Limit
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _infoBox("Pengeluaran Hari Ini", "Rp 20.000"),
                        _infoBox("Limit Harian", "Rp 50K"),
                      ],
                    )
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // 🔹 Ringkasan Gizi
              Text(
                "Ringkasan Gizi hari ini",
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  children: [
                    Row(
                      children: const [
                        Expanded(
                            child: _NutritionBox(
                                title: "Kalori",
                                value: "570",
                                unit: "kcal",
                                color: Colors.red)),
                        SizedBox(width: 12),
                        Expanded(
                            child: _NutritionBox(
                                title: "Protein",
                                value: "12",
                                unit: "g",
                                color: Colors.blue)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: const [
                        Expanded(
                            child: _NutritionBox(
                                title: "Karbo",
                                value: "95",
                                unit: "g",
                                color: Colors.orange)),
                        SizedBox(width: 12),
                        Expanded(
                            child: _NutritionBox(
                                title: "Serat",
                                value: "3",
                                unit: "g",
                                color: Colors.green)),
                      ],
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Catatan
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.lightbulb_outline, color: Colors.orange),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "Anak Anda perlu menambah asupan protein dan serat. "
                        "Sarankan untuk membeli makanan yang mengandung sayuran atau daging.",
                        style: GoogleFonts.poppins(fontSize: 13),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoBox(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.poppins(fontSize: 12)),
        const SizedBox(height: 4),
        Text(value,
            style:
                GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600))
      ],
    );
  }
}

class _NutritionBox extends StatelessWidget {
  final String title;
  final String value;
  final String unit;
  final Color color;

  const _NutritionBox({
    required this.title,
    required this.value,
    required this.unit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.circle, size: 10, color: color),
              const SizedBox(width: 6),
              Text(title,
                  style: GoogleFonts.poppins(
                      fontSize: 12, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 6),
          RichText(
            text: TextSpan(
              text: value,
              style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
              children: [
                TextSpan(
                  text: " $unit",
                  style: GoogleFonts.poppins(
                      fontSize: 12, color: Colors.grey),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
