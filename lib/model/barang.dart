class Barang {
  String? id;
  String? namaBarang;
  int? harga;
  int? jumlah;
  String? tanggalMasuk;
  String? tanggalKadaluwarsa;

  Barang({
    this.id,
    this.namaBarang,
    this.harga,
    this.jumlah,
    this.tanggalMasuk,
    this.tanggalKadaluwarsa,
  });

  factory Barang.fromJson(Map<String, dynamic> obj) {
    return Barang(
      id: obj['id']?.toString(),
      namaBarang: obj['nama_barang'],
      harga: int.tryParse(obj['harga'].toString()),
      jumlah: int.tryParse(obj['jumlah'].toString()),
      tanggalMasuk: obj['tanggal_masuk'],
      tanggalKadaluwarsa: obj['tanggal_kadaluwarsa'],
    );
  }
}