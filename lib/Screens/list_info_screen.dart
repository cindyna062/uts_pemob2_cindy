import 'package:flutter/material.dart';

// --- Daftar Gambar Statis dengan Detail ---
const List<Map<String, String>> _staticImageDetails = [
  {'path': 'assets/images/dance1.jpg', 'title': 'K-Pop Dance', 'desc': 'Gaya tari modern yang enerjik dan sinkron, dipopulerkan oleh grup musik Korea Selatan.'},
  {'path': 'assets/images/dance2.jpg', 'title': 'Modern Dance', 'desc': 'Tarian kontemporer yang menekankan kebebasan ekspresi dan emosi, berbeda dari balet klasik.'},
  {'path': 'assets/images/dance3.png', 'title': 'Tari Tradisional', 'desc': 'Tarian yang berasal dari warisan budaya suatu daerah, kaya akan makna historis dan ritual.'},
];
// ------------------------------------------

class ListInfoScreen extends StatefulWidget {
  const ListInfoScreen({super.key});

  @override
  State<ListInfoScreen> createState() => _ListInfoScreenState();
}

class _ListInfoScreenState extends State<ListInfoScreen> {

  // FUNGSI UNTUK MENAMPILKAN POP-UP (AlertDialog)
  void _showDanceDetail(BuildContext context, String title, String description) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(description),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Tutup'),
              onPressed: () {
                Navigator.of(context).pop(); // Perbaikan: titik koma (;) di akhir statement
              } 
            ), 
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(8.0),
            itemCount: _staticImageDetails.length,  
            itemBuilder: (context, index) {
              final imageDetail = _staticImageDetails[index];
              
              // --- Membungkus dengan GestureDetector ---
              return GestureDetector(
                onTap: () {
                  // Panggil fungsi pop-up saat gambar diklik
                  _showDanceDetail(
                    context, 
                    imageDetail['title']!, 
                    imageDetail['desc']!
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Stack( 
                    alignment: Alignment.bottomLeft, 
                    children: [
                      // Gambar
                      Image.asset(
                        imageDetail['path']!,
                        height: 180, 
                        fit: BoxFit.cover,
                        width: double.infinity, 
                      ),
                      // Teks di atas Gambar (Judul)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        margin: const EdgeInsets.all(10), 
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5), 
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          imageDetail['title']!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
              // -----------------------------------------------------
            },
          ),
        ),
      ],
    );
  }
}