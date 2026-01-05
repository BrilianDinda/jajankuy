import 'package:flutter/material.dart';
import 'Beranda/berandaorangtua_page.dart';
import 'Anak/anak_page.dart'; 
import 'Profile/profileortu_page.dart';

class DashboardOrangTua extends StatefulWidget {
  const DashboardOrangTua({super.key});

  @override
  State<DashboardOrangTua> createState() => _DashboardOrangTuaState();
}

class _DashboardOrangTuaState extends State<DashboardOrangTua> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    BerandaOrangTuaPage(),
    AnakPage(),           // ✅ akan menampilkan UI anak_page.dart
    ProfileOrtuPage (), // ✅ profile dari file terpisah
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.cyan,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: "Beranda",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.child_care),
            label: "Anak",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profil",
          ),
        ],

        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
