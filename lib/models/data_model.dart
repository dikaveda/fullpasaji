class DataModel {
  String namaMakanan;
  String deskripsi;
  String imageUrl;
  int hargaMakanan; // harga normal, angka biasa (25000)
  int diskonPersen; // diskon masing-masing makanan, 10 = 10%

  DataModel({
    required this.namaMakanan,
    required this.deskripsi,
    required this.imageUrl,
    required this.hargaMakanan,
    required this.diskonPersen,
  });

  // ===== DISKON =====
  // potongan per 1 porsi = harga x persen / 100
  int get potongan => (hargaMakanan * diskonPersen / 100).round();

  // harga setelah diskon
  int get hargaDiskon => hargaMakanan - potongan;
}
