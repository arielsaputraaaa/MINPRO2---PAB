import 'package:flutter/material.dart';
import '../models/produk.dart';
import 'tambah_produk_page.dart';
import 'detail_produk_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Produk> daftarProduk = [
    Produk(nama: "Semen Tiga Roda", kategori: "Material", harga: 65000, stok: 50),
    Produk(nama: "Cat Avian 5kg", kategori: "Cat", harga: 120000, stok: 20),
    Produk(nama: "Besi Beton 10mm", kategori: "Besi", harga: 75000, stok: 100),
    Produk(nama: "Paku 5cm", kategori: "Aksesoris", harga: 15000, stok: 200),
    Produk(nama: "Keramik 40x40", kategori: "Lantai", harga: 55000, stok: 75),
    Produk(nama: "Triplek 9mm", kategori: "Kayu", harga: 85000, stok: 40),
    Produk(nama: "Gergaji", kategori: "Alat", harga: 45000, stok: 30),
    Produk(nama: "Bor Listrik", kategori: "Alat", harga: 350000, stok: 10),
    Produk(nama: "Pasir 1 Kubik", kategori: "Material", harga: 300000, stok: 15),
    Produk(nama: "Batu Bata", kategori: "Material", harga: 1000, stok: 1000),
  ];

  void tambahProduk(Produk produkBaru) {
    setState(() {
      daftarProduk.add(produkBaru);
    });
  }

  void hapusProduk(int index) {
    setState(() {
      daftarProduk.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Berkah Inoa - Manajemen Toko"),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFF59E0B),
        onPressed: () async {
          final hasil = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TambahProdukPage(),
            ),
          );

          if (hasil != null) {
            tambahProduk(hasil);
          }
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: daftarProduk.length,
        itemBuilder: (context, index) {
          final produk = daftarProduk[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 4,
            child: ListTile(
              title: Text(
                produk.nama,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("Kategori: ${produk.kategori}\nStok: ${produk.stok}"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.info, color: Colors.blue),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DetailProdukPage(produk: produk),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => hapusProduk(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}