import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// Pastikan path ke dashboard benar
import '../Konsumen/dashboard_konsumen.dart'; 
import '../home_page.dart';

class VerifikasiEmailPage extends StatefulWidget {
  // Tambahkan userType untuk menentukan tujuan navigasi
  final String userType; 

  const VerifikasiEmailPage({
    super.key,
    required this.userType, // Wajib diisi saat navigasi
  });

  @override
  State<VerifikasiEmailPage> createState() => _VerifikasiEmailPageState();
}

class _VerifikasiEmailPageState extends State<VerifikasiEmailPage> {
  // Fungsi untuk menavigasi setelah verifikasi sukses (menggantikan Resend code)
  void _navigateToDashboard() {
    Widget destinationPage;
    
    // Logika penentuan navigasi berdasarkan userType
    if (widget.userType == 'orangtua') {
      destinationPage = HomePage();
    } else if (widget.userType == 'mahasiswa') {
      destinationPage = const DashboardKonsumen();
    } else {
      // Default fallback jika userType tidak terdefinisi
      destinationPage = const DashboardKonsumen(); 
    }

    // Menggunakan pushReplacement agar pengguna tidak bisa kembali ke halaman verifikasi
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => destinationPage,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            const SizedBox(height: 10),

            // ICON
            Center(
              child: Image.asset(
                "assets/images/email.png", 
                height: 120,
              ),
            ),

            const SizedBox(height: 30),

            // TITLE
            Text(
              "Verifikasi email anda",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            Text(
              "Silahkan masukkan kode verifikasi yang telah dikirim ke alamat email anda untuk menyelesaikan proses verifikasi",
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 30),

            // ====== INPUT KODE (6 kotak kosong tampilan saja) ======
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                6,
                (index) => Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                ),
              ),
            ),

        const SizedBox(height: 40),

        // ===================== VERIFY EMAIL BUTTON =====================
        OutlinedButton(
          onPressed: _navigateToDashboard,
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            side: const BorderSide(color: Colors.cyan, width: 1.5),
          ),
          child: Text(
            " Simpan ",
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.cyan,
            ),
          ),
        ),

      ],
    ),
  ),
);
    

  }
}