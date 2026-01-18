import 'package:dio/dio.dart';

class StoreProvider {
  // OLD API - For recommendations, popular items, etc.
  final Dio _oldApi = Dio(
    BaseOptions(
      baseUrl: 'https://alandnday-customer-behaviour-analysis.hf.space',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  // NEW API - For engagement features (popup, session, etc.)
  final Dio _newApi = Dio(
    BaseOptions(
      baseUrl: 'https://alandnday-ecommerce-engagement-api.hf.space',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  // ============================================================================
  // OLD API METHODS (using _oldApi)
  // ============================================================================

  // 1. Fetch Popular Items
  Future<List<dynamic>> getPopularItems() async {
    try {
      final response = await _oldApi.get('/popular', queryParameters: {'n': 10});
      Map<String, dynamic> raw = Map<String, dynamic>.from(
        response.data['popular_items'],
      );
      return raw.entries
          .map(
            (e) => {
              "name": e.key,
              "popularity": e.value,
              "price": (e.key.length * 10.5).toStringAsFixed(2),
            },
          )
          .toList();
    } catch (e) {
      print("Error Popular: $e");
      return [];
    }
  }

  // 2. Get Recommendations (SDG 12)
  Future<List<dynamic>> getRecommendations(
    List<String> cart,
    String userId,
  ) async {
    try {
      final response = await _oldApi.post(
        '/recommend',
        data: {'items': cart, 'customer_id': userId, 'n': 5},
      );
      return response.data['recommendations'] ?? [];
    } catch (e) {
      return [];
    }
  }

  // 3. Get Sustainable Alternatives
  Future<List<dynamic>> getAlternatives(String item) async {
    try {
      final response = await _oldApi.post(
        '/responsible-alternatives',
        data: {
          'items': [item],
          'n': 3,
        },
      );
      return response.data['alternatives'] ?? [];
    } catch (e) {
      return [];
    }
  }

  // 4. Check Risk Level (OLD API)
  Future<Map<String, dynamic>> checkRisk(String userId) async {
    try {
      final response = await _oldApi.post(
        '/irresponsible-check',
        data: {'customer_id': userId},
      );
      return response.data;
    } catch (e) {
      return {};
    }
  }

  // ============================================================================
  // NEW API METHODS (using _newApi) - For Engagement Features
  // ============================================================================

  // 5. Check Session (for popup) - NEW API
  Future<Map<String, dynamic>> checkSession(String userId) async {
    try {
      final response = await _newApi.post(
        '/customer/check-session',
        data: {
          'customer_id': userId,
          'last_login': DateTime.now().toIso8601String(),
        },
      );
      return response.data;
    } catch (e) {
      print("Error checking session: $e");
      return {
        'success': false,
        'show_popup': false,
      };
    }
  }

  // 6. Get Notification Content - NEW API
  Future<Map<String, dynamic>> getNotification(
    String userId,
    String type,
  ) async {
    try {
      final response = await _newApi.post(
        '/customer/notification',
        data: {
          'customer_id': userId,
          'type': type,
        },
      );
      return response.data;
    } catch (e) {
      print("Error getting notification: $e");
      return {};
    }
  }

  // 7. Get Customer Profile - NEW API
  Future<Map<String, dynamic>> getCustomerProfile(String userId) async {
    try {
      final response = await _newApi.post(
        '/customer/profile',
        data: {'customer_id': userId},
      );
      return response.data;
    } catch (e) {
      print("Error getting profile: $e");
      return {};
    }
  }

  // 8. Check Spending Alert at Checkout - NEW API
  Future<Map<String, dynamic>> checkSpendingAlert(
    String userId,
    double cartTotal,
  ) async {
    try {
      final response = await _newApi.post(
        '/customer/spending-alert',
        data: {
          'customer_id': userId,
          'cart_total': cartTotal,
        },
      );
      return response.data;
    } catch (e) {
      print("Error checking spending alert: $e");
      return {
        'success': false,
        'show_alert': false,
      };
    }
  }

  // 9. Get Upsell Opportunities - NEW API
  Future<Map<String, dynamic>> getUpsellOpportunities(
    String userId,
    List<String> cartItems,
  ) async {
    try {
      final response = await _newApi.post(
        '/revenue/upsell-opportunity',
        data: {
          'customer_id': userId,
          'cart_items': cartItems,
        },
      );
      return response.data;
    } catch (e) {
      print("Error getting upsell: $e");
      return {
        'success': false,
        'opportunities': [],
      };
    }
  }

  // 10. Get Re-engagement Strategy - NEW API
  Future<Map<String, dynamic>> getReEngagement(String userId) async {
    try {
      final response = await _newApi.post(
        '/customer/re-engagement',
        data: {'customer_id': userId},
      );
      return response.data;
    } catch (e) {
      print("Error getting re-engagement: $e");
      return {};
    }
  }
}