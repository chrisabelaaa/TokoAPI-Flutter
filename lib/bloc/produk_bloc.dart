import 'dart:convert';

import 'package:http/http.dart';
import 'package:tokokita/helpers/api.dart';
import 'package:tokokita/helpers/api_url.dart';
import 'package:tokokita/model/produk.dart';

class ProdukBloc {
  static Future<List<Produk>> getProduks() async {
    String apiUrl = ApiUrl.listProduk;
    var response = await Api().get(apiUrl);
    var jsonObj = json.decode(response.body);
    if (jsonObj is List) {
      return jsonObj
          .map((item) => Produk.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception("Gagal memuat produk: Respons API harus berupa Daftar (List) murni.");
    }
  }

  static Future addProduk({Produk? produk}) async {
    String apiUrl = ApiUrl.createProduk;

    var body = {
      "kode_produk": produk!.kodeProduk,
      "nama_produk": produk.namaProduk,
      "harga": produk.hargaProduk.toString()
    };

    var response = await Api().post(apiUrl, body);
    var jsonObj = json.decode(response.body);
    return jsonObj['status'];
  }

  static Future<bool> updateProduk({required Produk produk}) async {
    String apiUrl = ApiUrl.updateProduk(produk.id!);

    var body = {
      "kode_produk": produk.kodeProduk,
      "nama_produk": produk.namaProduk,
      "harga": produk.hargaProduk.toString()
    };

    print("URL: $apiUrl");
    print("Body: $body");

    var response = await Api().put(apiUrl, body);
    var jsonObj = json.decode(response.body);
    print("Response from update: $jsonObj");


    try {
      var jsonObj = json.decode(response.body);
      return jsonObj['status'] == true;
    } catch (e) {
      return false;
    }
    // return jsonObj['data'];
  }



  static Future<bool> deleteProduk({int? id}) async {
    String apiUrl = ApiUrl.deleteProduk(id!);

    var response = await Api().delete(apiUrl);

    if (response.body == 'true') {
      return true;
    } else if (response.body == 'false') {
      return false;
    }

    try {
      var jsonObj = json.decode(response.body);
      if (jsonObj is Map<String, dynamic> && jsonObj.containsKey('data')) {
        return jsonObj['data'] == true;
      }
    } catch (e) {
      print('Gagal decode JSON: $e');
    }

    return false;
  }

}