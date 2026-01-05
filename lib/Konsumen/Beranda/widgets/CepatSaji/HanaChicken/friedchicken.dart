import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class FriedChickenPage extends StatefulWidget {
  const FriedChickenPage({super.key});

  @override
  State<FriedChickenPage> createState() => _FriedChickenPageState();
}

class _FriedChickenPageState extends State<FriedChickenPage> {
  int quantity = 1;

  bool extraSaus = false;
  bool extraEsTeh = false;
  bool extraKentang = false;

  Future<void> addToCart() async {
    final prefs = await SharedPreferences.getInstance();

    List<Map<String, dynamic>> cartItems = [];
    String? data = prefs.getString("cart_items");

    if (data != null) {
      cartItems = List<Map<String, dynamic>>.from(jsonDecode(data));
    }

    cartItems.add({
      "name": "Fried Chicken",
      "price": 17000,
      "quantity": quantity,
    });

    await prefs.setString("cart_items", jsonEncode(cartItems));

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("✅ Berhasil ditambahkan ke keranjang")),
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
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  ClipRRect(
                    borderRadius: BorderRadius.circular(0),
                    child: Image.asset(
                      "assets/images/mieayam.png",
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text("Fried Chicken"),
                        Text("Rp 17.000"),
                      ],
                    ),
                  ),

                  const Divider(),
                ],
              ),
            ),
          ),

          // BUTTONS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.cyan,
                ),
                onPressed: addToCart,
                child: const Text(
                  "Tambah ke keranjang (Rp 17.000)",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
