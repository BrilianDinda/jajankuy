import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// --- 1. Definisi Kelas Data Pembayaran ---
class PaymentData {
  final String recipient;
  final String number;
  final String amount;
  final String cardNumber;
  final String transactionId;
  final String dateTime;
  final String note;

  PaymentData({
    required this.recipient,
    required this.number,
    required this.amount,
    required this.cardNumber,
    required this.transactionId,
    required this.dateTime,
    required this.note,
  });
}

// --- FUNGSI MAIN (Untuk menjalankan aplikasi standalone) ---
void main() {
  // Data dummy yang diambil dari gambar (Pembayaran Berhasil)
  final PaymentData dummySuccessData = PaymentData(
    recipient: "Ashle Robinson",
    number: "081234567890",
    amount: "Rp 37.000",
    cardNumber: "2412 7512 3412 3456",
    transactionId: "34525",
    dateTime: "12:30 20/11/25",
    note: "Thanks for lending me money yesterday. I had an absolute blast hanging out with you. See you next time! 🤝🍀",
  );

  // Data dummy untuk Pembayaran Gagal (Anda bisa mengganti 'true' di bawah menjadi 'false' untuk melihat tampilan gagal)
  // final PaymentData dummyFailedData = PaymentData(
  //   recipient: "John Doe",
  //   number: "0812xxxxxx",
  //   amount: "Rp 100.000",
  //   cardNumber: "XXXX XXXX XXXX 1234",
  //   transactionId: "34526",
  //   dateTime: "12:45 20/11/25",
  //   note: "Payment failed due to insufficient balance.",
  // );

  runApp(
    MaterialApp(
      title: 'Konfirmasi Pembayaran',
      debugShowCheckedModeBanner: false,
      home: KonfirmasiBayarPage(
        // Status diatur ke TRUE (Berhasil) secara default agar sesuai dengan gambar
        isSuccess: true, 
        data: dummySuccessData,
      ),
    ),
  );
}
// ------------------------------------------------------------------

// --- 2. Widget Utama KonfirmasiBayarPage ---
class KonfirmasiBayarPage extends StatelessWidget {
  final bool isSuccess;
  final PaymentData data;

  const KonfirmasiBayarPage({
    super.key,
    required this.isSuccess,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    // Tentukan warna dan teks berdasarkan status
    final Color primaryColor = isSuccess ? const Color(0xFF38C172) : Colors.redAccent;
    final String statusText = isSuccess ? "Pembayaran Berhasil" : "Pembayaran Gagal";
    final IconData statusIcon = isSuccess ? Icons.check : Icons.close;

    return Scaffold(
      // Background default harus diset ke warna putih
      backgroundColor: Colors.white, 
      
      // AppBar dihilangkan jika tidak dibutuhkan, tetapi dipertahankan untuk tampilan yang lengkap
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // Di aplikasi standalone, tombol back hanya akan menutup aplikasi jika tidak ada layar lain
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.grey.shade700),
          onPressed: () {
            // Logika untuk menavigasi kembali atau hanya membiarkan kosong di versi standalone
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- Bagian Status Ikon dan Teks ---
              Center(
                child: Column(
                  children: [
                    // Lingkaran luar (opacity) dan dalam (solid color)
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            statusIcon,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      statusText,
                      style: GoogleFonts.poppins(
                        color: primaryColor,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
              
              // --- Bagian Detail Pembayaran (Card Style) ---
              Container(
                decoration: BoxDecoration(
                  color: Colors.white, // Bagian Card tetap putih
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [ // Opsional: Untuk memberikan sedikit efek "floating card"
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 3), 
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Detail Baris
                      _buildDetailRow("Recipient", data.recipient),
                      _buildDetailRow("Number", data.number),
                      const Divider(height: 32, thickness: 0.5, color: Color(0xFFE0E0E0)),
                      
                      _buildDetailRow("You transferred", data.amount, isAmount: true),
                      _buildDetailRow("Card number", data.cardNumber),
                      _buildDetailRow("Transaction", data.transactionId),
                      _buildDetailRow("Time", data.dateTime),

                      const Divider(height: 32, thickness: 0.5, color: Color(0xFFE0E0E0)),
                      
                      // Bagian Note
                      Text(
                        "Note",
                        style: GoogleFonts.poppins(
                          color: Colors.grey.shade700,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        data.note,
                        style: GoogleFonts.poppins(
                          color: Colors.black87,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // --- Tombol Kembali ke Beranda ---
              ElevatedButton(
                onPressed: () {
                  // Di aplikasi standalone, ini hanya bisa mencetak pesan atau menutup (exit)
                  print("Kembali ke beranda ditekan.");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00C8F5),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  "Kembali ke beranda",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget pembantu untuk setiap baris detail
  Widget _buildDetailRow(String label, String value, {bool isAmount = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, top: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              color: Colors.grey.shade700,
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
              color: Colors.black87,
              fontSize: 15,
              fontWeight: isAmount ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}