import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  int saldoOrangTua = 0;

  @override
  void initState() {
    super.initState();
    _loadSaldo();
  }

  Future<void> _loadSaldo() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      saldoOrangTua = prefs.getInt('saldo_orang_tua') ?? 500000;
    });
  }

  Future<void> _transferSaldo(int nominal) async {
    final prefs = await SharedPreferences.getInstance();

    if (nominal <= 0 || nominal > saldoOrangTua) return;

    int saldoAnak = prefs.getInt('saldo_anak') ?? 0;

    saldoOrangTua -= nominal;
    saldoAnak += nominal;

    await prefs.setInt('saldo_orang_tua', saldoOrangTua);
    await prefs.setInt('saldo_anak', saldoAnak);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil Orang Tua"),
        centerTitle: true,
        elevation: 1,
        backgroundColor: Colors.blue,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.blue, width: 2),
              ),
              child: const CircleAvatar(
                radius: 45,
                child: Icon(Icons.person, size: 50),
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              "Akun Orang Tua",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            // ================= SALDO =================
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Saldo Orang Tua",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Rp $saldoOrangTua",
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        _showTransferDialog(context);
                      },
                      child: const Text("Transfer ke Anak"),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),

            _buildInfoTile("Nama", "Budi Santoso"),
            _buildInfoTile("Email", "budi@example.com"),
            _buildInfoTile("Nomor HP", "+62 812-3456-7890"),
            _buildInfoTile("Alamat", "Jl. Merpati No. 12, Bandung"),

            const Divider(height: 40),

            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Keluar", style: TextStyle(color: Colors.red)),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  // ================= DIALOG TRANSFER =================
  void _showTransferDialog(BuildContext context) {
    final TextEditingController controller =
        TextEditingController(text: "10000"); // default 10.000

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Transfer ke Anak"),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            prefixText: "Rp ",
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () async {
              final nominal = int.tryParse(controller.text) ?? 0;
              if (nominal <= 0 || nominal > saldoOrangTua) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Nominal tidak valid / saldo kurang"),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              await _transferSaldo(nominal);
              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Transfer Rp $nominal berhasil"),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text("Transfer"),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w500)),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}