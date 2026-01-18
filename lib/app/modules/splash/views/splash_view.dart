import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              PhosphorIcons.plant(PhosphorIconsStyle.fill),
              size: 80,
              color: Colors.green,
            ),
            SizedBox(height: 20),
            Text(
              "Shopper",
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 40),
            _btn("CUST0001-Responsible", "CUST0001", Colors.green),
            SizedBox(height: 16),
            _btn("CUST0064-Irresponsible", "CUST0064", Colors.red),
            SizedBox(height: 16),
            _btn("New User", "CUST999", Colors.blueGrey),
          ],
        ),
      ),
    );
  }

  Widget _btn(String label, String id, Color color) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.all(16),
          backgroundColor: color.withOpacity(0.1),
          foregroundColor: color,
          elevation: 0,
        ),
        onPressed: () => controller.selectPersona(id),
        child: Text(
          label,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
