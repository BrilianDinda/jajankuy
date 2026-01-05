import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'transaksi_berhasil_page.dart';

class IsiUlangPage extends StatefulWidget {
  const IsiUlangPage({super.key});

  @override
  State<IsiUlangPage> createState() => _IsiUlangPageState();
}

class _IsiUlangPageState extends State<IsiUlangPage> {
  final TextEditingController jumlahController = TextEditingController();

  int? selectedNominal;
  String? selectedMethod;

  final List<int> nominalList = [50000, 100000, 200000, 500000];
  final List<Map<String, String>> metodeList = [
    {"nama": "OVO", "saldo": "Rp 125.000"},
    {"nama": "GoPay", "saldo": "Rp 80.000"},
    {"nama": "Transfer Bank", "saldo": "Pilih bank Anda"},
    {"nama": "Kartu Kredit/Debit", "saldo": "Tambahkan kartu"},
    {"nama": "DANA", "saldo": "Rp 60.000"},
  ];

  void pilihNominal(int value) {
    setState(() {
      selectedNominal = value;
      jumlahController.text = value.toString();
    });
  }

  void pilihMetode(String nama) {
    setState(() {
      selectedMethod = nama;
    });
  }

  Future<void> konfirmasiIsiUlang() async {
    if (jumlahController.text.isEmpty || selectedMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Lengkapi nominal dan metode pembayaran")),
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    int nominal = int.parse(jumlahController.text);

    // ===== FIX SALDO ORANG TUA =====
    int saldoSekarang = prefs.getInt('saldo_orangtua') ?? 500000;
    int saldoBaru = saldoSekarang + nominal;
    await prefs.setInt('saldo_orangtua', saldoBaru);

    // ===== SIMPAN RIWAYAT =====
    List<String> riwayat =
        prefs.getStringList('riwayat_transaksi') ?? [];

    riwayat.insert(
      0,
      "Isi saldo: +Rp $nominal via $selectedMethod",
    );

    await prefs.setStringList('riwayat_transaksi', riwayat);

    // ===== SIMPAN NOTIFIKASI =====
    List<String> notif =
        prefs.getStringList('notifikasi') ?? [];

    notif.insert(
      0,
      "Isi ulang Rp $nominal via $selectedMethod berhasil",
    );

    await prefs.setStringList('notifikasi', notif);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TransaksiBerhasilPage(
          nominal: nominal.toString(),
          metode: selectedMethod!,
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Isi Ulang Saldo"), centerTitle: true),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text("Jumlah Isi Ulang"),
          const SizedBox(height: 8),

          TextField(
            controller: jumlahController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              prefixText: "Rp ",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 15),

          Wrap(
            spacing: 8,
            children: nominalList.map((nominal) {
              return ChoiceChip(
                label: Text("Rp $nominal"),
                selected: selectedNominal == nominal,
                onSelected: (_) => pilihNominal(nominal),
              );
            }).toList(),
          ),

          const SizedBox(height: 25),
          const Text("Pilih Metode Pembayaran"),
          const SizedBox(height: 10),

          ...metodeList.map((m) {
            bool isSelected = selectedMethod == m["nama"];

            return GestureDetector(
              onTap: () => pilihMetode(m["nama"]!),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? Colors.teal : Colors.grey.shade300,
                    width: isSelected ? 2 : 1,
                  ),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.account_balance_wallet, size: 28),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              m["nama"]!,
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            Text(m["saldo"]!),
                          ],
                        ),
                      ],
                    ),
                    isSelected
                        ? const Icon(Icons.check_circle, color: Colors.teal)
                        : const Icon(Icons.chevron_right),
                  ],
                ),
              ),
            );
          }).toList(),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              onPressed: konfirmasiIsiUlang,
              child: const Text("Konfirmasi Isi Ulang",
                  style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
