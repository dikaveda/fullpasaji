import 'package:pasdika/models/data_model.dart';

// satu baris di keranjang = 1 makanan + jumlahnya
class CartItem {
  final DataModel makanan;
  int qty;

  CartItem({
    required this.makanan,
    required this.qty,
  });

  // harga normal x jumlah (sebelum diskon)
  int get subtotalNormal => makanan.hargaMakanan * qty;

  // harga setelah diskon x jumlah (untuk tampilan per baris)
  int get subtotal => makanan.hargaDiskon * qty;

  // diskon baris ini, dihitung dari harga normal yang SUDAH kena PPN 5%
  double get diskonSetelahPpn =>
      subtotalNormal * 1.05 * makanan.diskonPersen / 100;
}
