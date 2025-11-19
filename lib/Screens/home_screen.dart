// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; 
import 'about_screen.dart';
import 'list_info_screen.dart'; 

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // HANYA ADA 2 WIDGET: List Info (0) dan About (1)
  final List<Widget> _widgetOptions = <Widget>[
    const ListInfoScreen(), // Indeks 0
    const AboutScreen(),    // Indeks 1
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, 
      onPopInvoked: (didPop) {
        if (didPop) return;
        SystemNavigator.pop(); 
      },
      child: Scaffold(
        appBar: AppBar(
          // Sesuaikan judul AppBar berdasarkan indeks yang dipilih
          title: Text(_selectedIndex == 0 ? 'List Info Dance' : 'Tentang Aplikasi'),
          automaticallyImplyLeading: false, 
          backgroundColor: Colors.blue, // Tambahkan warna biru pada header
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: _widgetOptions.elementAt(_selectedIndex),
        ),
        
        // Bottom Navigation Bar (HANYA DENGAN 2 ITEM)
        bottomNavigationBar: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.list_alt),
              label: 'List Info',
            ),
            // ITEM 'Profil' DIHAPUS DARI SINI
            BottomNavigationBarItem(
              icon: Icon(Icons.info_outline),
              label: 'About',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.blue[800],
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}