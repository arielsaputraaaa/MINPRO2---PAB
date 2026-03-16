import 'package:supabase_flutter/supabase_flutter.dart';

class ProdukService {

  final supabase = Supabase.instance.client;

  Future getProduk() async {

    final data = await supabase
        .from('produk')
        .select();

    return data;
  }

  Future tambahProduk(Map data) async {

    await supabase
        .from('produk')
        .insert(data);

  }

  Future updateProduk(String id, Map data) async {

    await supabase
        .from('produk')
        .update(data)
        .eq('id', id);

  }

  Future deleteProduk(String id) async {

    await supabase
        .from('produk')
        .delete()
        .eq('id', id);

  }

}