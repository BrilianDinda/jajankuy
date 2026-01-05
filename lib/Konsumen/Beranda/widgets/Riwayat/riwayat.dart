import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'detailriwayat.dart';

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "Riwayat Pesanan",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _orderCard(
              context: context,
              title: "Warung Sate Solo",
              date: "2023-10-26 14:30",
              status: "Selesai",
              statusColor: Colors.green,
              price: "Rp55.000",
            ),
            const SizedBox(height: 12),

            _orderCard(
              context: context,
              title: "Mie Ayam Bakso Pak Kumis",
              date: "2023-10-25 19:00",
              status: "Selesai",
              statusColor: Colors.green,
              price: "Rp32.000",
            ),
            const SizedBox(height: 12),

            _orderCard(
              context: context,
              title: "Kopi Kenangan",
              date: "2023-10-25 09:15",
              status: "Batal",
              statusColor: Colors.red,
              price: "Rp25.000",
            ),
            const SizedBox(height: 12),

            _orderCard(
              context: context,
              title: "Geprek Bensu",
              date: "2023-10-24 12:45",
              status: "Selesai",
              statusColor: Colors.green,
              price: "Rp40.000",
            ),
            const SizedBox(height: 12),

            _orderCard(
              context: context,
              title: "McDonald's",
              date: "2023-10-24 08:00",
              status: "Dalam Proses",
              statusColor: Colors.orange,
              price: "Rp67.000",
            ),
          ],
        ),
      ),
    );
  }

  Widget _orderCard({
    required BuildContext context,
    required String title,
    required String date,
    required String status,
    required Color statusColor,
    required String price,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Title + Lihat Detail
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RiwayatDetailPage(
                        title: title,
                        date: date,
                        status: status,
                        statusColor: statusColor,
                        price: price,
                      ),
                    ),
                  );
                },
                child: Row(
                  children: [
                    Text(
                      "Lihat Detail",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: Colors.cyan,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 14,
                      color: Colors.cyan,
                    ),
                  ],
                ),
              )
            ],
          ),

          const SizedBox(height: 4),

          // Date
          Text(
            date,
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
          ),

          const SizedBox(height: 2),

          // Status
          Text(
            status,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: statusColor,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          // Price
          Text(
            price,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
