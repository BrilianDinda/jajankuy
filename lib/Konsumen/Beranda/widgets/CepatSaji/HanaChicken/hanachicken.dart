import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import 'friedchicken.dart';
import 'keranjang.dart';

class HanaChickenPage extends StatefulWidget {
  const HanaChickenPage({super.key});

  @override
  State<HanaChickenPage> createState() => _HanaChickenPageState();
}

class _HanaChickenPageState extends State<HanaChickenPage> {
  int selectedTab = 0;
  int cartCount = 0;

  @override
  void initState() {
    super.initState();
    loadCartCount();
  }

  Future<void> loadCartCount() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString('cart_items');

    if (!mounted) return;

    if (data != null) {
      List decoded = jsonDecode(data);
      setState(() => cartCount = decoded.length);
    } else {
      setState(() => cartCount = 0);
    }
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

        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart, color: Colors.black),
                onPressed: () {
                  showKeranjangDialog(context);
                },
              ),
              if (cartCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      "$cartCount",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            //HEADER 
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(60),
                    child: _buildImage(
                      "assets/images/mieayam.png",
                      width: 60,
                      height: 60,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "MyChef Catering",
                        style: GoogleFonts.poppins(
                            fontSize: 17, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        "Makanan & Minuman",
                        style: GoogleFonts.poppins(
                            fontSize: 13, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // TAB BAR
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _tabItem("Menu", 0),
                _tabItem("Ulasan", 1),
                _tabItem("Foto", 2),
              ],
            ),

            const SizedBox(height: 14),

            // TAB CONTENT 
            if (selectedTab == 0) _menuContent(),
            if (selectedTab == 1) _ulasanContent(),
            if (selectedTab == 2) _fotoContent(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // TAB ITEM
  Widget _tabItem(String text, int index) {
    bool isActive = index == selectedTab;
    return InkWell(
      onTap: () => setState(() => selectedTab = index),
      child: Column(
        children: [
          Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              color: isActive ? Colors.black : Colors.grey.shade500,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            width: 50,
            height: 3,
            decoration: BoxDecoration(
              color: isActive ? Colors.cyan.shade600 : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          )
        ],
      ),
    );
  }

  // MENU CONTENT 
  Widget _menuContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _menuCard(
            title: "Fried Chicken",
            subtitle: "Crispy fried wings, thigh",
            price: "Rp 17.000",
            image: "assets/images/mieayam.png",
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FriedChickenPage()),
              );

              // refresh badge setelah balik
              loadCartCount();
            },
          ),

          _menuCard(
            title: "Chicken Salad",
            subtitle: "Healthy mix vegetables and grilled chicken",
            price: "Rp 22.000",
            image: "assets/images/mieayam.png",
          ),

          _menuCard(
            title: "Beef Burger",
            subtitle: "Grilled beef patty, cheese, lettuce",
            price: "Rp 25.000",
            image: "assets/images/mieayam.png",
          ),
        ],
      ),
    );
  }

  //  MENU CARD
  Widget _menuCard({
    required String title,
    required String subtitle,
    required String price,
    required String image,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: _buildImage(image, width: 70, height: 70),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: GoogleFonts.poppins(
                          fontSize: 15, fontWeight: FontWeight.w600)),
                  Text(subtitle,
                      style: GoogleFonts.poppins(
                          fontSize: 12, color: Colors.grey.shade600)),
                  const SizedBox(height: 4),
                  Text(price,
                      style: GoogleFonts.poppins(
                          fontSize: 13, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ULASAN CONTENT 
  Widget _ulasanContent() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 40),
        child: Text(
          "Belum ada ulasan",
          style: GoogleFonts.poppins(
              fontSize: 15, color: Colors.grey.shade600),
        ),
      ),
    );
  }

  // FOTO CONTENT
  Widget _fotoContent() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 40),
        child: Text(
          "Belum ada foto",
          style: GoogleFonts.poppins(
              fontSize: 15, color: Colors.grey.shade600),
        ),
      ),
    );
  }

  // IMAGE HANDLER 
  Widget _buildImage(String path, {double width = 60, double height = 60}) {
    if (path.startsWith("images/") || path.startsWith("assets/")) {
      return Image.asset(
        path,
        width: width,
        height: height,
        fit: BoxFit.cover,
      );
    } else {
      return Image.asset(
        path,
        width: width,
        height: height,
        fit: BoxFit.cover,
      );
    }
  }
}
