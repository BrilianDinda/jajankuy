import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class IsisaldoPage extends StatefulWidget {
  const IsisaldoPage({super.key});

  @override
  State<IsisaldoPage> createState() => _IsisaldoPageState();
}

class _IsisaldoPageState extends State<IsisaldoPage> {
  int selectedMethod = 0;
  int topUpAmount = 0;

  List<Map<String, dynamic>> methods = [
    {
      "name": "OVO",
      "balance": "Rp 125.000",
      "icon": Icons.account_balance_wallet,
    },
    {
      "name": "GoPay",
      "balance": "Rp 80.000",
      "icon": Icons.account_balance_wallet,
    },
    {
      "name": "Transfer Bank",
      "balance": "Pilih bank Anda",
      "icon": Icons.account_balance,
    },
    {
      "name": "Kartu Kredit/Debit",
      "balance": "Tambahkan kartu baru",
      "icon": Icons.credit_card,
    },
    {
      "name": "DANA",
      "balance": "Rp 80.000",
      "icon": Icons.account_balance_wallet,
    },
  ];

  void setAmount(int amount) {
    setState(() {
      topUpAmount = amount;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Isi Ulang Saldo",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Jumlah Isi Ulang",
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w600)),

            const SizedBox(height: 8),

            // Input saldo
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: Text(
                "Rp ${topUpAmount.toString()}",
                style: GoogleFonts.poppins(
                    fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ),

            const SizedBox(height: 10),

            // Quick amounts
            Wrap(
              spacing: 8,
              children: [
                _AmountButton(amount: "50.000", onTap: () => setAmount(50000)),
                _AmountButton(amount: "100.000", onTap: () => setAmount(100000)),
                _AmountButton(amount: "200.000", onTap: () => setAmount(200000)),
                _AmountButton(amount: "500.000", onTap: () => setAmount(500000)),
              ],
            ),

            const SizedBox(height: 20),

            Text("Pilih Metode Pembayaran",
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),

            Column(
              children: List.generate(
                methods.length,
                (index) => GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedMethod = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: selectedMethod == index
                            ? Colors.cyan
                            : Colors.grey.shade300,
                        width: selectedMethod == index ? 2 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(methods[index]["icon"],
                            color: Colors.black54, size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                methods[index]["name"],
                                style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                methods[index]["balance"],
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                        selectedMethod == index
                            ? const Icon(Icons.check_circle,
                                color: Colors.cyan)
                            : const Icon(Icons.chevron_right),
                      ],
                    ),
                  ),
                ),
              ),
            ),
   const SizedBox(height: 20),

            Text("Instruksi",
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),

            Text(
              "1. Pilih jumlah isi ulang yang diinginkan.\n"
              "2. Pilih salah satu metode pembayaran yang tersedia.\n"
              "3. Periksa kembali rincian sebelum melanjutkan.\n"
              "4. Klik tombol 'Konfirmasi Isi Ulang'.\n"
              "5. Ikuti petunjuk pembayaran.\n"
              "6. Tunggu saldo Anda berhasil ditambahkan.",
              style: GoogleFonts.poppins(fontSize: 13, height: 1.5),
            ),

            const SizedBox(height: 30),
           

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  if (topUpAmount <= 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Silahkan pilih jumlah isi ulang")),
                    );
                    return;
                  }

                  Navigator.pop(context, topUpAmount);
                },
                child: Text(
                  "Konfirmasi Isi Ulang",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _AmountButton extends StatelessWidget {
  final String amount;
  final VoidCallback onTap;

  const _AmountButton({required this.amount, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Chip(
        label: Text("Rp $amount"),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        backgroundColor: Colors.grey.shade200,
      ),
    );
  }
}
