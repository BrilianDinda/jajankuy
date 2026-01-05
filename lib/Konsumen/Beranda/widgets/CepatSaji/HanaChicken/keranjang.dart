import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';


Future<void> showKeranjangDialog(BuildContext context) async {
  final prefs = await SharedPreferences.getInstance();

  String? data = prefs.getString('cart_items');
  double saldo = prefs.getDouble('saldo') ?? 100000;

  List<Map<String, dynamic>> cartItems = [];

  if (data != null) {
    cartItems = List<Map<String, dynamic>>.from(jsonDecode(data));
  }

  if (cartItems.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Keranjang masih kosong")),
    );
    return;
  }

  double subtotal = cartItems.fold(
    0.0,
    (sum, item) => sum + (item['price'] * item['quantity']),
  );

  showDialog(
    context: context,
    builder: (_) {
      return StatefulBuilder(
        builder: (context, setState) {
          void deleteItem(int index) async {
            cartItems.removeAt(index);
            prefs.setString('cart_items', jsonEncode(cartItems));

            setState(() {});

            if (cartItems.isEmpty) {
              Navigator.pop(context);
            }
          }

          return Dialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Keranjang Belanja",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(height: 20),

                    // LIST ITEM
                    ...cartItems.asMap().entries.map((entry) {
                      int index = entry.key;
                      var item = entry.value;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "${item['name']} x${item['quantity']}",
                                style: const TextStyle(
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                            Text("Rp ${item['price']}"),
                            const SizedBox(width: 8),
                            InkWell(
                              onTap: () => deleteItem(index),
                              child: const Icon(Icons.delete,
                                  color: Colors.red),
                            ),
                          ],
                        ),
                      );
                    }).toList(),

                    const Divider(),

                    // WAKTU AMBIL
                    const Text("Waktu Pengambilan"),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<String>(
                      value: "Segera",
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                            value: "Segera", child: Text("Segera")),
                        DropdownMenuItem(
                            value: "Nanti", child: Text("Nanti")),
                      ],
                      onChanged: (value) {},
                    ),

                    const SizedBox(height: 20),

                    // TOTAL
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Total",
                            style:
                                TextStyle(fontWeight: FontWeight.bold)),
                        Text(
                          "Rp $subtotal",
                          style: const TextStyle(
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Saldo Anda"),
                        Text(
                          "Rp $saldo",
                          style:
                              const TextStyle(color: Colors.green),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // BAYAR
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (saldo >= subtotal) {
                            double newSaldo = saldo - subtotal;

                            prefs.setDouble('saldo', newSaldo);
                            prefs.remove('cart_items');

                            Navigator.pop(context);

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content:
                                      Text("Pembayaran berhasil ✅")),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content:
                                      Text(
                                          "Saldo tidak mencukupi ❌")),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                              vertical: 14),
                        ),
                        child: const Text(
                          "Bayar Sekarang",
                          style: TextStyle(
                              fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
