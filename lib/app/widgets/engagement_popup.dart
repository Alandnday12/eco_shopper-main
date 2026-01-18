import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../data/store_provider.dart';

class EngagementPopup {
  static final StoreProvider _api = StoreProvider();

  // Check and show popup if needed
  static Future<void> checkAndShow(String customerId) async {
    try {
      // Check if popup needed
      final sessionData = await _api.checkSession(customerId);

      if (sessionData['show_popup'] == true) {
        final popupType = sessionData['popup_type'];

        // Get notification content
        final notificationData = await _api.getNotification(
          customerId,
          popupType,
        );

        if (notificationData.isNotEmpty) {
          // Show popup
          Get.dialog(
            _buildPopup(notificationData, customerId),
            barrierDismissible: false,
          );
        }
      }
    } catch (e) {
      print('Error in checkAndShow: $e');
    }
  }

  // Build the popup dialog
  static Widget _buildPopup(
    Map<String, dynamic> data,
    String customerId,
  ) {
    final notification = data['notification'] ?? {};
    final actions = (notification['actions'] ?? []) as List;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon and Title
            Row(
              children: [
                Text(
                  _getIcon(notification['icon'] ?? 'info'),
                  style: TextStyle(fontSize: 40),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    notification['title'] ?? 'Notification',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: _getColor(notification['color'] ?? '#95a5a6'),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            // Message
            Text(
              notification['message'] ?? '',
              style: GoogleFonts.poppins(
                fontSize: 14,
                height: 1.5,
              ),
            ),
            SizedBox(height: 20),

            // Tips (if any)
            if (notification.containsKey('tips')) ...[
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Tips:',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              SizedBox(height: 8),
              ...((notification['tips'] as List).map(
                (tip) => Padding(
                  padding: EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        PhosphorIcons.checkCircle(PhosphorIconsStyle.fill),
                        color: Colors.green,
                        size: 18,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          tip,
                          style: GoogleFonts.poppins(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              )),
              SizedBox(height: 20),
            ],

            // Incentive (if any)
            if (notification.containsKey('incentive')) ...[
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange),
                ),
                child: Column(
                  children: [
                    Text(
                      '🎁 Special Offer',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        color: Colors.orange.shade800,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '${notification['incentive']['value']}% OFF',
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange.shade900,
                      ),
                    ),
                    Text(
                      'Code: ${notification['incentive']['code']}',
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
            ],

            // Action buttons
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.start,
              children: actions.map((action) {
                final isDismiss = action['action'] == 'dismiss';
                return isDismiss
                    ? TextButton(
                        onPressed: () => Get.back(),
                        child: Text(
                          action['label'],
                          style: GoogleFonts.poppins(),
                        ),
                      )
                    : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _getColor(
                            notification['color'] ?? '#3498db',
                          ),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        onPressed: () {
                          Get.back();
                          _handleAction(action['action']);
                        },
                        child: Text(
                          action['label'],
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // Get icon emoji based on type
  static String _getIcon(String icon) {
    switch (icon) {
      case 'warning':
        return '⚠️';
      case 'gift':
        return '🎁';
      case 'star':
        return '⭐';
      case 'cart':
        return '🛒';
      case 'info':
        return 'ℹ️';
      default:
        return 'ℹ️';
    }
  }

  // Convert hex color to Color
  static Color _getColor(String colorHex) {
    try {
      return Color(
        int.parse(colorHex.substring(1), radix: 16) + 0xFF000000,
      );
    } catch (e) {
      return Colors.blue;
    }
  }

  // Handle action buttons
  static void _handleAction(String action) {
    switch (action) {
      case 'open_budget_planner':
        // Navigate to budget planner screen
        Get.snackbar(
          'Coming Soon',
          'Budget planner feature',
          snackPosition: SnackPosition.BOTTOM,
        );
        break;
      case 'open_spending_insights':
        // Navigate to insights
        // You already have dashboard, so use that
        Get.toNamed('/dashboard');
        break;
      case 'open_catalog':
        // Already on home/catalog
        break;
      case 'open_deals':
        Get.snackbar(
          'Deals',
          'Special deals coming soon!',
          snackPosition: SnackPosition.BOTTOM,
        );
        break;
      case 'open_cart':
        Get.snackbar(
          'Cart',
          'Cart feature coming soon!',
          snackPosition: SnackPosition.BOTTOM,
        );
        break;
      case 'open_vip_catalog':
        Get.snackbar(
          'VIP Catalog',
          'Exclusive items for VIP customers',
          snackPosition: SnackPosition.BOTTOM,
        );
        break;
      case 'open_rewards':
        Get.snackbar(
          'Rewards',
          'Your rewards program',
          snackPosition: SnackPosition.BOTTOM,
        );
        break;
      case 'clear_cart':
        Get.snackbar(
          'Cart Cleared',
          'Your cart has been cleared',
          snackPosition: SnackPosition.BOTTOM,
        );
        break;
      default:
        break;
    }
  }
}