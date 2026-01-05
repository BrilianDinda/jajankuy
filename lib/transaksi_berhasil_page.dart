import 'package:flutter/material.dart';
import 'home_page.dart';

class TransaksiBerhasilPage extends StatelessWidget {
  final String nominal;
  final String metode;

  const TransaksiBerhasilPage({
    super.key,
    required this.nominal,
    required this.metode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          "Transaksi Berhasil",
          style: TextStyle(color: Colors.black),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, size: 100, color: Colors.green),

            const SizedBox(height: 20),

            const Text(
              "Isi Ulang Berhasil!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text("Rp $nominal telah ditambahkan",
                style: TextStyle(fontSize: 16, color: Colors.grey[700])),

            const SizedBox(height: 5),

            Text("Metode: $metode",
                style: TextStyle(fontSize: 16, color: Colors.grey[700])),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => HomePage()),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  "Kembali ke Beranda",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
