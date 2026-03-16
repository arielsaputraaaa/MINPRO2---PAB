import 'package:flutter/material.dart';

class ProdukCard extends StatelessWidget {

  final Map produk;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const ProdukCard({
    super.key,
    required this.produk,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 3,

      child: ListTile(

        title: Text(
          produk['nama'],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

        subtitle: Text(
          "Stok: ${produk['stok']} | ${produk['kategori']}",
        ),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [

            Text(
              "Rp ${produk['harga']}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(width: 10),

            IconButton(
              icon: const Icon(
                Icons.edit,
                color: Colors.orange,
              ),
              onPressed: onEdit,
            ),

            IconButton(
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),
              onPressed: onDelete,
            ),

          ],
        ),
      ),
    );
  }
}