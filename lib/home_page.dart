import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'isi_ulang_page.dart';
import 'profil_page.dart';
import 'notifikasi_page.dart';
import 'profil_anak_page.dart';
import 'atur_limit_page.dart';
import 'riwayat_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int? limitHarian;
  int? limitTerpakai;
  int currentIndex = 0;
  int notifCount = 0;

  int saldoOrangTua = 500000;

  @override
  void initState() {
    super.initState();
    _loadLimit();
    _loadNotifCount();
    _loadSaldoOrangTua();
  }

    Future<void> _loadSaldoOrangTua() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      saldoOrangTua = prefs.getInt('saldo_orangtua') ?? 500000;
    });
  }


  Future<void> _loadLimit() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      limitHarian = prefs.getInt("limit_harian") ?? 50000;
      limitTerpakai = prefs.getInt("limit_terpakai") ?? 30000;
    });
  }

  Future<void> _loadNotifCount() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      notifCount = prefs.getInt("notif_count") ?? 0;
    });
  }

  Future<void> _clearNotifCount() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt("notif_count", 0);
    setState(() {
      notifCount = 0;
    });
  }

  // ====== Semua Page Dibungkus IndexedStack (Navbar tidak hilang) ======
  List<Widget> get pages => [
        buildBerandaPage(),
        ProfilAnakPage(),
        ProfilPage(),
      ];

  @override
  Widget build(BuildContext context) {
    double progress = 0;
    if (limitHarian != null && limitHarian! > 0) {
      progress = (limitTerpakai ?? 0) / limitHarian!;
      if (progress > 1) progress = 1;
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),

      bottomNavigationBar: buildModernNavbar(),
    );
  }

  // ========================= NAVBAR =========================
  Widget buildModernNavbar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(22),
          topRight: Radius.circular(22),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          navItem(
            icon: Icons.home,
            label: "Beranda",
            active: currentIndex == 0,
            onTap: () async {
              await _loadSaldoOrangTua();
              setState(() => currentIndex = 0);
            },

          ),

          // === ICON ANAK FLOATING ===
          GestureDetector(
            onTap: () {
              setState(() => currentIndex = 1);
            },
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Icon(
                Icons.child_care,
                size: 36,
                color: currentIndex == 1 ? Colors.blue : Colors.grey,
              ),
            ),
          ),

          navItem(
            icon: Icons.person,
            label: "Profil",
            active: currentIndex == 2,
            onTap: () {
              setState(() => currentIndex = 2);
            },
          ),
        ],
      ),
    );
  }

  Widget navItem({
    required IconData icon,
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: active ? Colors.blue : Colors.grey, size: 28),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: active ? Colors.blue : Colors.grey,
              fontWeight: active ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  // ========================== BERANDA ==========================
  Widget buildBerandaPage() {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text("Beranda", style: TextStyle(color: Colors.black)),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none, color: Colors.black),
                onPressed: () async {
                  await _clearNotifCount();
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => NotifikasiPage()),
                  );
                },
              ),
              if (notifCount > 0)
                Positioned(
                  right: 10,
                  top: 10,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      notifCount.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSaldoCard(context),
            const SizedBox(height: 20),
            buildAnakSaya(context),
            const SizedBox(height: 20),
            buildLimitBelanja(context),
            const SizedBox(height: 20),
            buildAktivitasTerakhir(),
          ],
        ),
      ),
    );
  }

// ========================== CARD SALDO ==========================
Widget buildSaldoCard(BuildContext context) {
  return Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xff38bdf8), Color(0xff0ea5e9)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(24),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Saldo Kamu",
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
        const SizedBox(height: 6),
        Text(
          "Rp $saldoOrangTua",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 18),

        /// ===== ROW ICON =====
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// ISI ULANG
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => IsiUlangPage()),
                );
              },
              child: Column(
                children: const [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.add, size: 30, color: Colors.blue),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Isi Ulang",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
            ),

            /// RIWAYAT
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RiwayatPage()),
                );
              },
              child: Column(
                children: const [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.receipt_long,
                      size: 30,
                      color: Colors.blue,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Riwayat",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}


  // ========================== ANAK SAYA ==========================
  Widget buildAnakSaya(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Anak saya",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),

        GestureDetector(
          onTap: () {
            setState(() => currentIndex = 1);
          },

          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),

            child: Row(
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.blueAccent,
                  child: Icon(Icons.child_care,
                      size: 32, color: Colors.white),
                ),
                const SizedBox(width: 12),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Alif Rahman",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),

                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        "Sedang sekolah",
                        style: TextStyle(color: Colors.blue, fontSize: 12),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        )
      ],
    );
  }

  // ========================== LIMIT BELANJA ==========================
  Widget buildLimitBelanja(BuildContext context) {
    double progress = limitTerpakai != null && limitHarian != null
        ? limitTerpakai! / limitHarian!
        : 0;

    if (progress > 1) progress = 1;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Text("Limit belanja anak",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Spacer(),
              Text("Aktif", style: TextStyle(color: Colors.green)),
            ],
          ),
          const SizedBox(height: 10),

          Text("Limit Harian: Rp ${limitHarian ?? 0}"),
          const SizedBox(height: 6),

          LinearProgressIndicator(
            value: progress,
            color: Colors.yellow.shade700,
            backgroundColor: Colors.grey.shade200,
          ),

          const SizedBox(height: 10),

          GestureDetector(
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AturLimitPage()),
              );
              _loadLimit();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                "Atur Limit",
                style: TextStyle(
                    color: Colors.blue, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ========================== AKTIVITAS ==========================
  Widget buildAktivitasTerakhir() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Aktivitas Terakhir",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),

        for (int i = 0; i < 3; i++)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: const [
                Icon(Icons.fastfood, size: 40, color: Colors.orange),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Nasi Goreng",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w500)),
                    Text("Hari ini, 10:30",
                        style: TextStyle(color: Colors.grey)),
                  ],
                ),
                Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text("- Rp 15.000",
                        style: TextStyle(
                            color: Colors.red, fontWeight: FontWeight.bold)),
                    Text("Sisa: Rp 50.000",
                        style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                )
              ],
            ),
          ),
      ],
    );
  }
}
