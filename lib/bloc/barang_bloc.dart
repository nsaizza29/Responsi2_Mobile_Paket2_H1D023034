import 'dart:convert';
import 'package:izzamart/helpers/api.dart';
import 'package:izzamart/helpers/api_url.dart';
import 'package:izzamart/model/barang.dart';

class BarangBloc {

  // GET semua barang
  static Future<List<Barang>> getBarangs() async {
    String apiUrl = ApiUrl.listBarang;

    var response = await Api().get(apiUrl);
    var jsonObj = json.decode(response.body);

    List<dynamic> listBarang = (jsonObj as Map<String, dynamic>)['data'];

    List<Barang> barangs = [];
    for (int i = 0; i < listBarang.length; i++) {
      barangs.add(Barang.fromJson(listBarang[i]));
    }

    return barangs;
  }

  // ADD barang
  static Future addBarang({Barang? barang}) async {
    String apiUrl = ApiUrl.createBarang;

    var body = {
      "nama_barang": barang!.namaBarang,
      "harga": barang.harga.toString(),
      "jumlah": barang.jumlah.toString(),
      "tanggal_masuk": barang.tanggalMasuk,
      "tanggal_kadaluwarsa": barang.tanggalKadaluwarsa,
    };

    var response = await Api().post(apiUrl, body);
    var jsonObj = json.decode(response.body);

    return jsonObj["status"];
  }

  // UPDATE barang
  static Future updateBarang({required Barang barang}) async {
    String apiUrl = ApiUrl.updateBarang(int.parse(barang.id!));

    var body = {
      "nama_barang": barang.namaBarang,
      "harga": barang.harga.toString(),
      "jumlah": barang.jumlah.toString(),
      "tanggal_masuk": barang.tanggalMasuk,
      "tanggal_kadaluwarsa": barang.tanggalKadaluwarsa,
    };

    var response = await Api().put(apiUrl, jsonEncode(body));
    var jsonObj = json.decode(response.body);

    return jsonObj["status"];
  }

  // DELETE barang
  static Future<bool> deleteBarang({int? id}) async {
    String apiUrl = ApiUrl.deleteBarang(id!);

    var response = await Api().delete(apiUrl);
    var jsonObj = json.decode(response.body);

    return (jsonObj as Map<String, dynamic>)["data"];
  }
}
