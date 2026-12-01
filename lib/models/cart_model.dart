import 'package:pasdika/models/data_model.dart';

// satu baris di keranjang = 1 makanan + jumlahnya
class CartItem {
  final DataModel makanan;
  int qty;

  CartItem({
    required this.makanan,
    required this.qty,
  });

  // harga makanan x jumlah
  int get subtotal => makanan.hargaMakanan * qty;
}
