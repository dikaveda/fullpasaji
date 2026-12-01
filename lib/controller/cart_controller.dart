import 'package:get/get.dart';
import 'package:pasdika/models/cart_model.dart';
import 'package:pasdika/models/data_model.dart';
import 'package:pasdika/utils/format_rupiah.dart';

// keranjang dipakai di banyak halaman (Home, Transaksi, Keranjang)
// jadi didaftarkan SEKALI di main.dart pakai Get.put(..., permanent: true)
// lalu di halaman lain diambil pakai Get.find<CartController>()
class CartController extends GetxController {
  var cartList = <CartItem>[].obs;

  // ===== TAMBAH / UBAH ISI KERANJANG =====

  void tambahKeKeranjang(DataModel makanan, int jumlah) {
    // cek apakah makanan ini sudah ada di keranjang
    int index = cartList.indexWhere(
      (item) => item.makanan.namaMakanan == makanan.namaMakanan,
    );

    if (index == -1) {
      // belum ada -> tambah baris baru
      cartList.add(CartItem(makanan: makanan, qty: jumlah));
    } else {
      // sudah ada -> tambah jumlahnya saja
      cartList[index].qty += jumlah;
      cartList.refresh(); // wajib, supaya Obx tahu isi list berubah
    }

    Get.snackbar("berhasil", "${makanan.namaMakanan} x $jumlah masuk keranjang");
  }

  void tambahQty(int index) {
    cartList[index].qty++;
    cartList.refresh();
  }

  void kurangQty(int index) {
    if (cartList[index].qty > 1) {
      cartList[index].qty--;
      cartList.refresh();
    } else {
      // qty tinggal 1 lalu dikurangi -> hapus dari keranjang
      cartList.removeAt(index);
    }
  }

  void hapusItem(int index) {
    cartList.removeAt(index);
  }

  // ===== HITUNG-HITUNGAN (rumus sama dengan halaman transaksi) =====

  int get jumlahBarang {
    int total = 0;
    for (var item in cartList) {
      total += item.qty;
    }
    return total;
  }

  // total harga normal (sebelum diskon)
  double get subtotalNormal {
    double total = 0;
    for (var item in cartList) {
      total += item.subtotalNormal;
    }
    return total;
  }

  // total harga setelah diskon tiap makanan
  double get subtotal {
    double total = 0;
    for (var item in cartList) {
      total += item.subtotal;
    }
    return total;
  }

  double get totalDiskon => subtotalNormal - subtotal;

  double get ppn => subtotal * 0.05;

  double get totalBayar => subtotal + ppn;

  // ===== BAYAR SEMUA ISI KERANJANG =====

  void checkout() {
    if (cartList.isEmpty) {
      Get.snackbar("error", "keranjang masih kosong");
      return;
    }

    // daftar barang untuk ditampilkan di dialog
    String daftar = "";
    for (var item in cartList) {
      daftar += "${item.makanan.namaMakanan} x ${item.qty}\n";
    }

    String total = formatRupiah(totalBayar);
    Get.defaultDialog(
      title: "Rincian Pembayaran",
      middleText: "$daftar\n"
          "Harga Normal : ${formatRupiah(subtotalNormal)}\n"
          "Diskon : -${formatRupiah(totalDiskon)}\n"
          "Subtotal : ${formatRupiah(subtotal)}\n"
          "PPN (5%) : ${formatRupiah(ppn)}\n"
          "Total Bayar : $total",
      textConfirm: "Bayar",
      textCancel: "Batal",
      onConfirm: () {
        cartList.clear();
        Get.back(); // tutup dialog
        Get.snackbar("berhasil", "pembayaran $total berhasil");
      },
    );
  }
}
