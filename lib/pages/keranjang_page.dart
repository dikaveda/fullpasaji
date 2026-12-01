import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pasdika/controller/cart_controller.dart';
import 'package:pasdika/utils/format_rupiah.dart';

class KeranjangPage extends StatelessWidget {
  KeranjangPage({super.key});

  final controller = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Keranjang")),
      body: Obx(() {
        // keranjang kosong
        if (controller.cartList.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey),
                SizedBox(height: 10),
                Text("Keranjang masih kosong"),
              ],
            ),
          );
        }

        return Column(
          children: [
            // ===== DAFTAR MAKANAN DI KERANJANG =====
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(10),
                itemCount: controller.cartList.length,
                itemBuilder: (context, index) {
                  final item = controller.cartList[index];
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    child: Row(
                      children: [
                        Image.network(
                          item.makanan.imageUrl,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                          webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
                          errorBuilder: (context, error, stackTrace) => SizedBox(
                            width: 80,
                            height: 80,
                            child: Icon(Icons.fastfood),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.makanan.namaMakanan,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: 4),
                              // harga normal dicoret + harga diskon
                              Row(
                                children: [
                                  Text(
                                    formatRupiah(item.makanan.hargaMakanan),
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Text(
                                    "${formatRupiah(item.makanan.hargaDiskon)} "
                                    "(-${item.makanan.diskonPersen}%)",
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                              Text(
                                formatRupiah(item.subtotal),
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // tombol kurang, jumlah, tambah, hapus
                        IconButton(
                          onPressed: () => controller.kurangQty(index),
                          icon: Icon(Icons.remove_circle_outline),
                        ),
                        Text(item.qty.toString(), style: TextStyle(fontSize: 16)),
                        IconButton(
                          onPressed: () => controller.tambahQty(index),
                          icon: Icon(Icons.add_circle_outline),
                        ),
                        IconButton(
                          onPressed: () => controller.hapusItem(index),
                          icon: Icon(Icons.delete_outline, color: Colors.red),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // ===== RINGKASAN + TOMBOL BAYAR =====
            Card(
              margin: EdgeInsets.all(10),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    _baris(
                      "Subtotal (${controller.jumlahBarang} item)",
                      formatRupiah(controller.subtotal),
                    ),
                    _baris("PPN (5%)", formatRupiah(controller.ppn)),
                    _baris(
                      "Total Sebelum Diskon",
                      formatRupiah(controller.totalSebelumDiskon),
                    ),
                    _baris("Diskon", "-${formatRupiah(controller.totalDiskon)}"),
                    Divider(),
                    _baris(
                      "Total Bayar",
                      formatRupiah(controller.totalBayar),
                      tebal: true,
                    ),
                    SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: controller.checkout,
                        icon: Icon(Icons.payment),
                        label: Text("Bayar", style: TextStyle(fontSize: 16)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _baris(String label, String nilai, {bool tebal = false}) {
    final gaya = TextStyle(
      fontSize: tebal ? 18 : 15,
      fontWeight: tebal ? FontWeight.bold : FontWeight.normal,
    );
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: gaya),
          Text(nilai, style: gaya),
        ],
      ),
    );
  }
}
