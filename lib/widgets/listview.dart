import 'package:flutter/material.dart';
import 'package:tugas5/models/buku.dart';
import 'package:tugas5/screens/detail_page.dart';

Widget buildListView() {
  Buku data = Buku();
  return ListView.builder(
    itemCount: data.dataBuku.length,
    itemBuilder: (context, index) {
      final item = data.dataBuku[index];
      return Card(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: ListTile(
          leading: Image.network(
            item['gambar']!,
            width: 100,
            fit: BoxFit.cover,
          ),
          title: Text(item['judul'] ?? 'Judul Tidak Ada'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailPage(
                  judul: item['judul']!,
                  gambar: item['gambar']!,
                ),
              ),
            );
          },
        ),
      );
    },
  );
}
