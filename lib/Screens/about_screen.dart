import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  
  // Ganti dengan Nama dan NPM Anda
  static const String _nama = "Cindy Marcellina"; 
  static const String _npm = "23552011031";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/app_logo.png', // GANTI ke .jpg jika logo Anda masih JPG
              height: 250, // Sesuaikan ukuran logo
            ),
            const SizedBox(height: 20),
            

            const Text(
              'Aplikasi Fabulous Dances Crew',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('Versi 1.0.0', style: TextStyle(fontSize: 16)),
            Divider(height: 40),
            Text(
              'Aplikasi ini dibuat untuk memenuhi tugas proyek UTS mata kuliah Pemograman Mobile 2 dengan dosen pengampu Ibu Nova Agustina, S.T., M.Kom.',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40),
            // Informasi Copyright (point 1.g)
            Text(
              'Copyright © 2025 by $_nama ($_npm)',
              style: const TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}