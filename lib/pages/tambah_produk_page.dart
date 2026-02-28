import 'package:flutter/material.dart';
import '../models/produk.dart';

class TambahProdukPage extends StatefulWidget {
  const TambahProdukPage({super.key});

  @override
  State<TambahProdukPage> createState() => _TambahProdukPageState();
}

class _TambahProdukPageState extends State<TambahProdukPage> {
  final _formKey = GlobalKey<FormState>();
  final namaController = TextEditingController();
  final kategoriController = TextEditingController();
  final hargaController = TextEditingController();
  final stokController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Produk")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: namaController,
                decoration: const InputDecoration(labelText: "Nama Produk"),
                validator: (value) =>
                    value!.isEmpty ? "Wajib diisi" : null,
              ),
              TextFormField(
                controller: kategoriController,
                decoration: const InputDecoration(labelText: "Kategori"),
                validator: (value) =>
                    value!.isEmpty ? "Wajib diisi" : null,
              ),
              TextFormField(
                controller: hargaController,
                decoration: const InputDecoration(labelText: "Harga"),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: stokController,
                decoration: const InputDecoration(labelText: "Stok"),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF59E0B),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final produkBaru = Produk(
                      nama: namaController.text,
                      kategori: kategoriController.text,
                      harga: int.parse(hargaController.text),
                      stok: int.parse(stokController.text),
                    );

                    Navigator.pop(context, produkBaru);
                  }
                },
                child: const Text("Simpan"),
              )
            ],
          ),
        ),
      ),
    );
  }
}