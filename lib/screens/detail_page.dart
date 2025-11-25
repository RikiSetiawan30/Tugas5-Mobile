import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String judul;
  final String gambar;

  const DetailPage({
    super.key,
    required this.judul,
    required this.gambar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(judul)),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Gambar buku
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    gambar,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                ),

                SizedBox(height: 20),

                // Judul buku
                Text(
                  judul,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
