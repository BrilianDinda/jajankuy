import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilAnakPage extends StatefulWidget {
  const ProfilAnakPage({super.key});

  @override
  State<ProfilAnakPage> createState() => _ProfilAnakPageState();
}

class _ProfilAnakPageState extends State<ProfilAnakPage> {
  int saldoAnak = 0;

  @override
  void initState() {
    super.initState();
    _loadSaldoAnak();
  }

  Future<void> _loadSaldoAnak() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      saldoAnak = prefs.getInt('saldo_anak') ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil Anak"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 1,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // FOTO PROFIL ANAK
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.teal, width: 2),
              ),
              child: const CircleAvatar(
                radius: 45,
                backgroundColor: Colors.teal,
                child: Icon(Icons.child_care, size: 50, color: Colors.white),
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              "Akun Anak",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),

            // ================= SALDO ANAK =================
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.teal.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Saldo Anak",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Rp $saldoAnak",
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                "Saldo diisi oleh orang tua"),
                          ),
                        );
                      },
                      child: const Text(
                        "Isi Saldo Anak",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 25),

            // INFORMASI ANAK
            _buildInfoItem("Nama Anak", "Alif Rahman"),
            _buildInfoItem("Umur", "10 Tahun"),
            _buildInfoItem("Kelas", "Kelas 4 SD"),
            _buildInfoItem("Sekolah", "SD Negeri 1 Bandung"),

            const SizedBox(height: 25),
            const Divider(),
            const SizedBox(height: 15),

            // ================= GIZI =================
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Rincian Gizi Hari Ini",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 12),
            _buildGiziCard(),

            const SizedBox(height: 25),

            ListTile(
              leading: const Icon(Icons.history),
              title: const Text("Riwayat Transaksi"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Pengaturan Anak"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.teal.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w500)),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildGiziCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Column(
        children: [
          _giziRow("Kalori", "1200 kkal"),
          _giziRow("Protein", "45 g"),
          _giziRow("Karbohidrat", "200 g"),
          _giziRow("Serat", "18 g"),
        ],
      ),
    );
  }

  Widget _giziRow(String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w500)),
          Text(value,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
