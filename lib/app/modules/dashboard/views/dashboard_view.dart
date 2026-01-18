import 'package:eco_shopper/controllers/global_store_controller.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/dashboard_controller.dart';

class DashboardView extends GetView<GlobalStoreController> {
  const DashboardView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Spending Analysis")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Obx(() {
              bool isRisk = controller.spendingRisk.value == "High";
              return Container(
                width: double.infinity,
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isRisk ? Colors.red[50] : Colors.green[50],
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: isRisk ? Colors.red : Colors.green),
                ),
                child: Column(
                  children: [
                    Text("Risk Level", style: TextStyle(fontSize: 16)),
                    Text(
                      controller.spendingRisk.value.toUpperCase(),
                      style: GoogleFonts.poppins(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: isRisk ? Colors.red : Colors.green,
                      ),
                    ),
                  ],
                ),
              );
            }),
            SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Guidance:",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: Obx(
                () => ListView.builder(
                  itemCount: controller.guidance.length,
                  itemBuilder: (ctx, i) => ListTile(
                    leading: Text("💡"),
                    title: Text(controller.guidance[i]),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
