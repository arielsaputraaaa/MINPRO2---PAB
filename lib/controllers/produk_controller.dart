import 'package:get/get.dart';
import '../services/produk_service.dart';

class ProdukController extends GetxController {

  final ProdukService service = ProdukService();

  var produkList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    getProduk();
  }

  void getProduk() async {
    final data = await service.getProduk();
    produkList.value = List<Map<String, dynamic>>.from(data);
  }

  void tambahProduk(Map data) async {
    await service.tambahProduk(data);
    getProduk();
  }

  void updateProduk(String id, Map data) async {
    await service.updateProduk(id, data);
    getProduk();
  }

  void deleteProduk(String id) async {
    await service.deleteProduk(id);
    getProduk();
  }
}