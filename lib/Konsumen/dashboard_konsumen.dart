import 'package:flutter/material.dart';

// Import halaman
import 'Beranda/beranda_page.dart';
import 'Profile/profile_page.dart';
import 'Pesanan/pesanan_page.dart';


class DashboardKonsumen extends StatefulWidget {
  const DashboardKonsumen({super.key});

  @override
  State<DashboardKonsumen> createState() => _DashboardKonsumenState();
}

class _DashboardKonsumenState extends State<DashboardKonsumen> {
  int _currentIndex = 0;

  // Daftar halaman
  final List<Widget> _pages = [
    const BerandaPage(),
    const PesananPage (),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.cyan,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: "Beranda",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: "Pesanan",
          ),
         
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profil",
          ),
        ],

        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
