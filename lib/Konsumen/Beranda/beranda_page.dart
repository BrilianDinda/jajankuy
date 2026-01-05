import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'widgets/isisaldo.dart';
import 'widgets/CepatSaji/cepatsaji.dart';
import 'widgets/Riwayat/riwayat.dart';
import 'widgets/Bayar/bayar_page.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  int saldo = 0;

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

              // 🔍 Lokasi + Search
              Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    const Icon(Icons.location_on_rounded, color: Colors.red),
    const SizedBox(width: 8),

    // Kolom Untuk Nama dan Alamat
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Telkom University",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            "JL. Telekomunikasi No.1, Terusan Buahbatu, Sukapura, "
            "Kec. Dayeuhkolot, Bandung, Jawa Barat 40257",
            maxLines: 3,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    ),
  ],
),

              const SizedBox(height: 8),

              TextField(
                decoration: InputDecoration(
                  hintText: "Hari ini mau makan apa?",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 💳 CARD SALDO
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.cyan,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.account_balance_wallet,
                            color: Colors.white),
                        const SizedBox(width: 10),
                        Text(
                          "Saldo Kamu",
                          style: GoogleFonts.poppins(color: Colors.white),
                        )
                      ],
                    ),

                    const SizedBox(height: 5),

                   Text(
  "Rp ${saldo.toString()}",
  style: GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  ),
),


                    const SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [

                        // BAYAR → SCAN QR
                        GestureDetector(
                          onTap: () async {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const ScanPage()),
                            );
                          },
                          child: const _MenuAction(
                            icon: Icons.qr_code_scanner,
                            title: "Bayar",
                          ),
                        ),

                        // ISI SALDO
                        GestureDetector(
  onTap: () async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const IsisaldoPage()),
    );

    if (result != null && result is int) {
      setState(() {
        saldo += result;   // saldo bertambah otomatis
      });
    }
  },
  child: const _MenuAction(
    icon: Icons.add_circle_outline,
    title: "Isi Saldo",
  ),
),

                        // RIWAYAT
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const RiwayatPage()),
                            );
                          },
                          child: const _MenuAction(
                              icon: Icons.history, title: "Riwayat"),
                        ),
                      ],
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🥗 Kategori
              SizedBox(
                height: 95,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    const _Category(icon: Icons.rice_bowl, title: "Nasi"),
                    const _Category(icon: Icons.dining, title: "Menu Sehat"),
                    const _Category(icon: Icons.local_drink, title: "Minuman"),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const CepatSajiPage()),
                        );
                      },
                      child: const _Category(
                          icon: Icons.lunch_dining, title: "Cepat Saji"),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              Text("Pilihan Menu",
                  style: GoogleFonts.poppins(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              SizedBox(
                height: 95,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    _HorizontalCard(title: "Sembako"),
                    _HorizontalCard(title: "Diskon %"),
                    _HorizontalCard(title: "Terdekat"),
                    _HorizontalCard(title: "Terlaris"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ============================================================================
              // REKOMENDASI
              // ============================================================================
              Text("Rekomendasi untuk anda",
                  style: GoogleFonts.poppins(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const RekomendasiList(),

              const SizedBox(height: 20),

              // ============================================================================
              // PROMO
              // ============================================================================
              Text("Promo Diskon hingga 50%",
                  style: GoogleFonts.poppins(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const PromoList(),
            ],
          ),
        ),
      ),
    );
  }
}



// ============================================================================
//  WIDGET TAMBAHAN
// ============================================================================

class _MenuAction extends StatelessWidget {
  final IconData icon;
  final String title;
  const _MenuAction({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 30),
        const SizedBox(height: 6),
        Text(title, style: GoogleFonts.poppins(color: Colors.white)),
      ],
    );
  }
}

class _Category extends StatelessWidget {
  final IconData icon;
  final String title;
  const _Category({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 85,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.cyan.shade50,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(icon, size: 34, color: Colors.cyan),
          const SizedBox(height: 6),
          Text(title, style: GoogleFonts.poppins(fontSize: 12))
        ],
      ),
    );
  }
}

class _HorizontalCard extends StatelessWidget {
  final String title;
  const _HorizontalCard({required this.title});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Center(
        child: Text(title,
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
      ),
    );
  }
}



// ============================================================================
//  LIST REKOMENDASI
// ============================================================================
class RekomendasiList extends StatelessWidget {
  const RekomendasiList();

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> rekomendasi = [
      {
        "name": "Ayam Geprek Ibu",
        "image": "assets/images/ayamgeprek.png",
        "description": "Aneka Nasi, Sambal Geprek",
        "rating": "4.7",
      },
      {
        "name": "Mie Ayam Bakso",
        "image": "assets/images/mieayam.png",
        "description": "Mie Ayam, Bakso",
        "rating": "4.5",
      },
      {
        "name": "Burger",
        "image": "assets/images/Burger.png",
        "description": "Burger, Kentang Goreng",
        "rating": "4.8",
      },
       {
        "name": "Kebab Enak",
        "image": "assets/images/kebab.jpg",
        "description": "Kebab, Saus Spesial",
        "rating": "4.7",
      },
      {
        "name": "Sphagetti Carbonara",
        "image": "assets/images/sphagetti.png",
        "description": "Sphagetti, Saus Carbonara",
        "rating": "4.5",
      },
      {
        "name": "Milkshake Coklat",
        "image": "assets/images/milkshake.png",
        "description": "Varian Coklat, Vanilla, Strawberry",
        "rating": "4.8",
      },
    ];

    return RekomenListBuilder(products: rekomendasi);
  }
}



// ============================================================================
//  LIST PROMO
// ============================================================================
class PromoList extends StatelessWidget {
  const PromoList();

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> promo = [
      {
        "name": "Kopi Susu Gula Aren",
        "image": "assets/images/Kopisusu.png",
        "description": "Kopi, susu, gula aren",
        "promo": "Buy 1 Get 1",
        "rating": "4.9",
      },
      {
        "name": "Ice Cream Cup",
        "image": "assets/images/icecream.png",
        "description": "Cokelat, Taro, Strawberry",
        "promo": "5% OFF ",
        "rating": "4.6",
      },
      {
        "name": "Nasi Goreng Spesial",
        "image": "assets/images/nasigoreng.png",
        "description": "Nasi, telur, ayam",
        "promo" : "30% OFF",
        "rating": "4.8",
      },
       {
        "name": "Salad Buah",
        "image": "assets/images/salad.png",
        "description": "Salad sayur dan buah segar",
        "promo": "50% OFF",
        "rating": "4.7",
      },
      {
        "name": "Jus Buah Segar",
        "image": "assets/images/Jus.png",
        "description": "Jus mangga, jeruk, apel",
        "promo": "10% OFF",
        "rating": "4.5",
      },
      {
        "name": "Donat",
        "image": "assets/images/Donat.png",
        "description": "Varian Topping Donat",
        "promo": "Buy 2 Get 1",
        "rating": "4.8",
      },

    ];

    return PromoListBuilder(products: promo);
  }
}



// ============================================================================
//  PRODUCT LIST BUILDER → DIPAKAI OLEH PROMO & REKOMENDASI
// ============================================================================
class RekomenListBuilder extends StatelessWidget {
  final List<Map<String, String>> products;

  const RekomenListBuilder({required this.products});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        itemBuilder: (context, index) {
          final item = products[index];

          return Container(
            width: 180,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 5,
                  offset: const Offset(2, 3),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                // GAMBAR
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                  child: AspectRatio(
                    aspectRatio: 16 / 10,
                    child: _buildImage(item["image"]!),
                  ),
                ),

                // NAMA
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
                  child: Text(
                    item["name"]!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),

                // DESKRIPSI
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                  child: Text(
                    item["description"]!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey[700],
                    ),
                  ),
                ),

                const SizedBox(height: 6),
                  
                // RATING
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.star, size: 16, color: Colors.orange),
                      const SizedBox(width: 4),
                      Text(
                        item["rating"]!,
                        style: GoogleFonts.poppins(fontSize: 12),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}


class PromoListBuilder extends StatelessWidget {
  final List<Map<String, String>> products;

  const PromoListBuilder({required this.products});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        itemBuilder: (context, index) {
          final item = products[index];

          return Container(
            width: 180,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 5,
                  offset: const Offset(2, 3),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                // GAMBAR
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                  child: AspectRatio(
                    aspectRatio: 16 / 10,
                    child: _buildImage(item["image"]!),
                  ),
                ),

                // NAMA
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
                  child: Text(
                    item["name"]!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),

                // DESKRIPSI
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                  child: Text(
                    item["description"]!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey[700],
                    ),
                  ),
                ),

                const SizedBox(height: 6),
                  // PROMO
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                  child: Text(
                    item["promo"]!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.orange[700],
                    ),
                  ),
                ),

                const SizedBox(height: 6),

                // RATING
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.star, size: 16, color: Colors.orange),
                      const SizedBox(width: 4),
                      Text(
                        item["rating"]!,
                        style: GoogleFonts.poppins(fontSize: 12),
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}



// ============================================================================
//  HELPER IMAGE
// ============================================================================
Widget _buildImage(String path) {
  if (path.startsWith("http")) {
    return Image.network(path, fit: BoxFit.cover);
  }
  return Image.asset(path, fit: BoxFit.cover);
}
