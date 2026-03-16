import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/produk_controller.dart';

class FormProdukPage extends StatefulWidget {

  final Map<String, dynamic>? produk;

  const FormProdukPage({super.key, this.produk});

  @override
  State<FormProdukPage> createState() => _FormProdukPageState();
}

class _FormProdukPageState extends State<FormProdukPage> {

  final nama = TextEditingController();
  final kategori = TextEditingController();
  final harga = TextEditingController();
  final stok = TextEditingController();

  final ProdukController controller = Get.find();

  @override
  void initState() {
    super.initState();

    if (widget.produk != null) {
      nama.text = widget.produk!['nama'];
      kategori.text = widget.produk!['kategori'];
      harga.text = widget.produk!['harga'].toString();
      stok.text = widget.produk!['stok'].toString();
    }
  }

  @override
  Widget build(BuildContext context) {

    bool isEdit = widget.produk != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? "Edit Produk" : "Tambah Produk"),
        backgroundColor: Colors.orange,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: nama,
              decoration: const InputDecoration(labelText: "Nama Produk"),
            ),

            TextField(
              controller: kategori,
              decoration: const InputDecoration(labelText: "Kategori"),
            ),

            TextField(
              controller: harga,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Harga"),
            ),

            TextField(
              controller: stok,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Stok"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 45),
              ),
              onPressed: () {

                if (isEdit) {

                  controller.updateProduk(
                    widget.produk!['id'],
                    {
                      "nama": nama.text,
                      "kategori": kategori.text,
                      "harga": int.parse(harga.text),
                      "stok": int.parse(stok.text),
                    },
                  );

                } else {

                  controller.tambahProduk({
                    "nama": nama.text,
                    "kategori": kategori.text,
                    "harga": int.parse(harga.text),
                    "stok": int.parse(stok.text),
                  });

                }

                Get.back();
              },

              child: Text(isEdit ? "Update Produk" : "Simpan Produk"),
            )

          ],
        ),
      ),
    );
  }
}