import 'dart:convert';
import 'dart:developer';

import 'package:eco_shopper/app/data/store_provider.dart';
import 'package:get/get.dart';

class GlobalStoreController extends GetxController {
  final StoreProvider api = StoreProvider();

  // --- State ---
  var currentUserId = "".obs;
  var cart = <String>[].obs;
  var spendingRisk = "Unknown".obs;
  var guidance = <String>[].obs;
  var classification = "".obs;

  // --- Actions ---
  void login(String id) {
    currentUserId.value = id;
    cart.clear();
    spendingRisk.value = "Unknown";
    guidance.clear();
    fetchRiskAnalysis(); // Pre-load analysis
  }

  void addToCart(String item) {
    cart.add(item);
    Get.snackbar("Cart", "$item added!");
  }

  void fetchRiskAnalysis() async {
    final userId = currentUserId.value;

    // LOG 1: Log the input being sent to the API
    log('--- Fetching Risk Analysis for User: $userId ---');

    try {
      var data = await api.checkRisk(userId);

      // LOG 2: Log the raw data received
      // Using jsonEncode makes maps easier to read in the console
      log('Risk API Response: ${jsonEncode(data)}');

      if (data.isNotEmpty) {
        spendingRisk.value = data['risk_level'] ?? "Low";
        classification.value = data['spending_classification'] ?? "";
        guidance.value = List<String>.from(data['guidance'] ?? []);

        log('Risk Analysis updated successfully.');
      } else {
        log('Risk Analysis returned empty data.');
      }
    } catch (e) {
      // LOG 3: Catch any API errors
      log('Error fetching risk analysis: $e');
    }
  }
}
