import 'package:eco_shopper/app/data/store_provider.dart';
import 'package:eco_shopper/controllers/global_store_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetailController extends GetxController {
  final StoreProvider api = StoreProvider();
  final GlobalStoreController global = Get.find();
  late Map<String, dynamic> product;
  var alternatives = <dynamic>[].obs;
  var recommendations = <dynamic>[].obs;

  @override
  void onInit() {
    super.onInit();
    product = Get.arguments;
    loadData();
  }

  void loadData() async {
    // 1. Get SDG 12 Alternatives
    alternatives.value = await api.getAlternatives(product['name']);

    // 2. Get AI Recommendations based on Cart + This Item
    var simCart = List<String>.from(global.cart)..add(product['name']);
    recommendations.value = await api.getRecommendations(
      simCart,
      global.currentUserId.value,
    );
  }

  void addToCart() {
    global.addToCart(product['name']);
  }

  void bundleItem(String itemName) {
    Get.snackbar(
      "Bundle Updated",
      "$itemName added! 5% Discount Applied.",
      backgroundColor: Colors.green,
      colorText: Colors.white,
      icon: Icon(Icons.check_circle, color: Colors.white),
    );
    // Add logic here to actually update cart price
  }
}
