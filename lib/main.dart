import 'package:pasdika/controller/cart_controller.dart';
import 'package:pasdika/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  // keranjang dipakai di banyak halaman, jadi didaftarkan sekali di sini
  // permanent: true -> tidak ikut terhapus waktu pindah halaman
  Get.put(CartController(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "My Learning App",
      debugShowCheckedModeBanner: false, // hilangkan pita DEBUG di pojok kanan atas
      initialRoute: Routes.login,
      getPages: Routes.myPages,
    );
  }
}