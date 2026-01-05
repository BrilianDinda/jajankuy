import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TransferSaldoPage extends StatefulWidget {
  const TransferSaldoPage({super.key});

  @override
  State<TransferSaldoPage> createState() => _TransferSaldoPageState();
}

class _TransferSaldoPageState extends State<TransferSaldoPage> {
  final int defaultNominal = 10000;

  Future<void> transferSaldo() async {
    final prefs = await SharedPreferences.getInstance();

    int saldoOrangTua = prefs.getInt('saldo_orangtua') ?? 500000;
    int saldoAnak = prefs.getInt('saldo_anak') ?? 0;

    // Cegah saldo minus
    if (saldoOrangTua < defaultNominal) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Saldo tidak mencukupi"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Update saldo
    saldoOrangTua -= defaultNominal;
    saldoAnak += defaultNominal;

    await prefs.setInt('saldo_orangtua', saldoOrangTua);
    await prefs.setInt('saldo_anak', saldoAnak);

        // ===== RIWAYAT =====
    List<String> riwayat =
        prefs.getStringList('riwayat_transaksi') ?? [];

    riwayat.insert(
      0,
      "Transfer ke anak: -Rp $defaultNominal",
    );

    await prefs.setStringList('riwayat_transaksi', riwayat);

    Navigator.pop(context, true);


    // ===== SIMPAN NOTIFIKASI =====
    List<String> notifikasi =
        prefs.getStringList('notifikasi') ?? [];

    notifikasi.insert(
      0,
      "Berhasil transfer Rp $defaultNominal ke anak",
    );

    await prefs.setStringList('notifikasi', notifikasi);

    // Kembali & beri sinyal sukses
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Transfer Saldo"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Transfer saldo ke anak",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            const Text(
              "Nominal default",
              style: TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 10),

            const Text(
              "Rp 10.000",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: transferSaldo,
                child: const Text("Kirim ke Anak"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}