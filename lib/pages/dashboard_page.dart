import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/produk_controller.dart';
import '../widgets/produk_card.dart';
import 'form_produk_page.dart';
import 'pengaturan_page.dart';

class DashboardPage extends StatelessWidget {

  final ProdukController controller = Get.put(ProdukController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Dashboard Produk"),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Get.to(PengaturanPage());
            },
          )
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add),
        onPressed: () {
          Get.to(FormProdukPage());
        },
      ),

      body: Obx(() {

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.produkList.length,
          itemBuilder: (context, i) {

            final Map<String, dynamic> produk = controller.produkList[i];

            return ProdukCard(
              produk: produk,

              onDelete: () {
                controller.deleteProduk(produk['id']);
              },

              onEdit: () {
                Get.to(
                  FormProdukPage(
                    produk: produk,
                  ),
                );
              },
            );
          },
        );

      }),
    );
  }
}