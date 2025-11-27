class Produk {
  int? id;
  String? kodeProduk;
  String? namaProduk;
  int? hargaProduk;

  Produk({this.id, this.kodeProduk, this.namaProduk, this.hargaProduk});

  factory Produk.fromJson(Map<String, dynamic> obj) {
    int? parseSafeInt(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      return int.tryParse(value.toString());
    }

    return Produk(
      id: parseSafeInt(obj['id']),

      kodeProduk: obj['kode_produk'] as String?,
      namaProduk: obj['nama_produk'] as String?,


      hargaProduk: parseSafeInt(obj['harga']),
    );
  }
}