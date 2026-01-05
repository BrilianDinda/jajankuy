import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'widgets/isisaldoortu.dart';
import 'widgets/isisaldoanak.dart';

class BerandaOrangTuaPage extends StatelessWidget {
  const BerandaOrangTuaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage("assets/user.jpg"),
            ),
            const SizedBox(width: 10),
            Text(
              "Halo, Orang Tua",
              style: GoogleFonts.poppins(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_outlined, color: Colors.black),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ============ SALDO CARD ==============
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE1F8FF),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Saldo Kamu",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      )),
                  const SizedBox(height: 4),
                  Text("Rp 500.000",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      )),
                  Text(
                    "Ketuk untuk riwayat",
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: Colors.black54),
                  ),
                  const SizedBox(height: 16),
Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      // ==== TOMBOL ISI SALDO ====
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const IsisaldoOrtuPage()),
                          );
                        },
                        child: Column(
                          children: [
                            const Icon(Icons.add_circle, color: Colors.black54),
                            const SizedBox(height: 5),
                            Text("Isi Saldo",
                                style: GoogleFonts.poppins(fontSize: 12)),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const IsiSaldoAnakPage()),
                          );
                        },
                        child: Column(
                          children: [
                            const Icon(Icons.add_circle, color: Colors.black54),
                            const SizedBox(height: 5),
                            Text("Saldo Anak",
                                style: GoogleFonts.poppins(fontSize: 12)),
                          ],
                        ),
                      ),

                  
                      Column(
                        children: [
                          const Icon(Icons.history, color: Colors.black54),
                          const SizedBox(height: 5),
                          Text("Riwayat",
                              style: GoogleFonts.poppins(fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ============ ANAK ==============
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Anak saya",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text("Lihat Semua",
                    style: GoogleFonts.poppins(
                        fontSize: 13, color: Colors.cyan)),
              ],
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFDFF3FF),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage("assets/user.jpg"),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Joe Alexander",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            )),
                        Text("Sedang sekolah",
                            style: GoogleFonts.poppins(
                                fontSize: 12, color: Colors.cyan)),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 16),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ============ LIMIT BELANJA ==============
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Limit belanja anak",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                Row(
                  children: [
                    const Icon(Icons.circle, color: Colors.amber, size: 12),
                    const SizedBox(width: 4),
                    Text("Aktif",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.amber,
                        )),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Limit Harian",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      )),

                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: 0.4,
                    color: Colors.cyan,
                    backgroundColor: Colors.grey.shade300,
                    minHeight: 6,
                  ),

                  const SizedBox(height: 8),
                  Text("Tersisa Rp 35.000 dari Rp 50.000 hari ini",
                      style: GoogleFonts.poppins(
                          fontSize: 12, color: Colors.black54)),

                  const SizedBox(height: 10),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                    decoration: BoxDecoration(
                      color: Colors.cyan.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "Atur Limit",
                      style: GoogleFonts.poppins(
                          color: Colors.cyan, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ============ AKTIVITAS ==============
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Aktifitas Terakhir",
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Text("Lihat Semua",
                    style: GoogleFonts.poppins(
                        fontSize: 13, color: Colors.cyan)),
              ],
            ),

            const SizedBox(height: 12),

            Column(
              children: List.generate(4, (index) => _aktivitasItem()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _aktivitasItem() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage("assets/food.png"),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Nasi Goreng",
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600, fontSize: 14)),
                Text("Hari ini, 13:30",
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text("-Rp 15.000",
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600, color: Colors.red)),
              Text("Sisa: Rp 50.000",
                  style: GoogleFonts.poppins(
                      fontSize: 12, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}
