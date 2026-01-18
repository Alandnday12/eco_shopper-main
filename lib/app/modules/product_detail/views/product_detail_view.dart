import 'package:eco_shopper/controllers/global_store_controller.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../controllers/product_detail_controller.dart';

class ProductDetailView extends GetView<ProductDetailController> {
  const ProductDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String _getLocalImage(String itemName) {
      // Convert to lowercase to make matching easier
      final name = (itemName ?? '').toLowerCase();

      if (name.contains('headphone')) return 'images/headphone.jpeg';
      if (name.contains('keyboard')) return 'images/keyboard.jpeg';
      if (name.contains('monitor')) return 'images/monitor.jpeg';
      if (name.contains('mouse')) return 'images/mouse.jpeg';
      if (name.contains('phone'))
        return 'images/smartphone.jpeg'; // Matches 'smartphone' or 'phone'
      if (name.contains('watch'))
        return 'images/smartwatch.jpg'; // Note: .jpg extension

      // Default fallback if no match is found
      return 'images/laptop.jpeg';
    }

    final GlobalStoreController globalCtrl = Get.find<GlobalStoreController>();
    return Scaffold(
      appBar: AppBar(title: Text(controller.product['name'])),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image & Price
            Container(
              height: 200,
              color: Colors.grey[200],
              child: Image.asset(
                _getLocalImage(
                  controller.product['name'],
                ), // Uses the item name to pick the pic
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 20),
            Text(
              "\$${controller.product['price']}",
              style: GoogleFonts.poppins(fontSize: 24, color: Colors.green),
            ),

            SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: controller.addToCart,
              icon: Icon(PhosphorIcons.shoppingCart()),
              label: Text("Add to Cart"),
            ),

            // SDG 12 Alternatives

            // Recommendations
            SizedBox(height: 30),
            Text(
              "Recommendations",
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Obx(
              () => Text(
                globalCtrl.spendingRisk.value == "Low"
                    ? "Responsible buyer, 5% discount applied"
                    : globalCtrl.spendingRisk.value == "High"
                    ? "To get 5% discount please add 1 more recommended items"
                    : '',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 8,
                  color: globalCtrl.spendingRisk.value == "Low"
                      ? Colors.green
                      : globalCtrl.spendingRisk.value == "High"
                      ? Colors.red
                      : Colors.transparent,
                ),
              ),
            ),
            SizedBox(height: 5),
            Obx(
              () => Container(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.recommendations.length,
                  itemBuilder: (ctx, i) {
                    var rec = controller.recommendations[i];
                    return Container(
                      width: 150,
                      margin: EdgeInsets.only(right: 10),
                      color: Colors.grey[100],
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            rec['item'],
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "Conf: ${(rec['confidence'] * 100).toInt()}%",
                            style: TextStyle(fontSize: 10, color: Colors.blue),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
