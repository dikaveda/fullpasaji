import 'package:pasdika/models/data_model.dart';
import 'package:get/get.dart';

// data dummy lokal sesuai lampiran soal (List<Model>)
class DataController extends GetxController {
  RxList<DataModel> listData = RxList<DataModel>([
    DataModel(
      namaMakanan: "Nasi Goreng Spesial",
      hargaMakanan: 25000,
      diskonPersen: 10,
      deskripsi:
          "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk.",
      imageUrl:
          "https://thumb.wikimedia.org/wikipedia/commons/thumb/3/3e/Nasi_goreng_indonesia.jpg/500px-Nasi_goreng_indonesia.jpg",
    ),
    DataModel(
      namaMakanan: "Ayam Bakar Madu",
      hargaMakanan: 30000,
      diskonPersen: 15,
      deskripsi:
          "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.",
      imageUrl:
          "https://thumb.wikimedia.org/wikipedia/commons/thumb/7/78/Ayam_bakar.jpg/500px-Ayam_bakar.jpg",
    ),
    DataModel(
      namaMakanan: "Sate Ayam Madura",
      hargaMakanan: 28000,
      diskonPersen: 5,
      deskripsi:
          "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.",
      imageUrl:
          "https://thumb.wikimedia.org/wikipedia/commons/thumb/6/67/Sate_Ayam_Madura.jpg/500px-Sate_Ayam_Madura.jpg",
    ),
    DataModel(
      namaMakanan: "Mie Ayam Bakso",
      hargaMakanan: 20000,
      diskonPersen: 20,
      deskripsi:
          "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.",
      imageUrl:
          "https://thumb.wikimedia.org/wikipedia/commons/thumb/6/6c/Mi_Ayam_Bakso_%282%29.jpg/500px-Mi_Ayam_Bakso_%282%29.jpg",
    ),
    DataModel(
      namaMakanan: "Es Teh Manis Jumbo",
      hargaMakanan: 8000,
      diskonPersen: 25,
      deskripsi:
          "Minuman teh melati segar dengan gula asli dan es batu kristal.",
      imageUrl:
          "https://thumb.wikimedia.org/wikipedia/commons/thumb/6/64/Es_teh_manis.jpg/500px-Es_teh_manis.jpg",
    ),
  ]);
}
