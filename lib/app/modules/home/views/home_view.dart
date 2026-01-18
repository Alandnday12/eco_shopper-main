import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String _getLocalImage(String itemName) {
      final name = (itemName ?? '').toLowerCase();

      if (name.contains('headphone')) return 'images/headphone.jpeg';
      if (name.contains('keyboard')) return 'images/keyboard.jpeg';
      if (name.contains('monitor')) return 'images/monitor.jpeg';
      if (name.contains('mouse')) return 'images/mouse.jpeg';
      if (name.contains('phone')) return 'images/smartphone.jpeg';
      if (name.contains('watch')) return 'images/smartwatch.jpg';

      return 'images/laptop.jpeg';
    }

    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(
            "Persona: ${controller.global.currentUserId}",
            style: GoogleFonts.poppins(fontSize: 14),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(PhosphorIcons.chartLine()),
            onPressed: controller.goToDashboard,
          ),
          IconButton(
            icon: Icon(PhosphorIcons.signOut()),
            onPressed: controller.logout,
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value)
          return Center(child: CircularProgressIndicator());
        return GridView.builder(
          padding: EdgeInsets.all(16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
          ),
          itemCount: controller.popularItems.length,
          itemBuilder: (ctx, i) {
            var item = controller.popularItems[i];
            return GestureDetector(
              onTap: () => controller.goToDetail(item),
              child: Card(
                child: Column(
                  children: [
                    Expanded(
                      child: Image.asset(
                        _getLocalImage(item['name']),
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        item['name'],
                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
} 