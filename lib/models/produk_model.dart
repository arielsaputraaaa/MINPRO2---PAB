class Produk {

  String id;
  String nama;
  String kategori;
  int harga;
  int stok;

  Produk({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.stok,
  });

  factory Produk.fromJson(Map<String, dynamic> json) {

    return Produk(
      id: json['id'],
      nama: json['nama'],
      kategori: json['kategori'],
      harga: json['harga'],
      stok: json['stok'],
    );
  }
}