import 'package:eco_shopper/app/data/store_provider.dart';
import 'package:eco_shopper/app/routes/app_pages.dart';
import 'package:eco_shopper/controllers/global_store_controller.dart';
import 'package:eco_shopper/app/widgets/engagement_popup.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final StoreProvider api = StoreProvider();
  final GlobalStoreController global = Get.find();

  var popularItems = <dynamic>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchItems();
    // Check and show popup when home screen loads
    _checkEngagement();
  }

  void fetchItems() async {
    isLoading(true);
    popularItems.value = await api.getPopularItems();
    isLoading(false);
  }

  // NEW: Check if user needs engagement popup
  Future<void> _checkEngagement() async {
    // Wait a bit for screen to load
    await Future.delayed(Duration(milliseconds: 500));
    
    // Check and show popup if needed
    await EngagementPopup.checkAndShow(global.currentUserId.value);
  }

  void logout() {
    Get.offAllNamed(Routes.SPLASH);
  }

  void goToDashboard() {
    Get.toNamed(Routes.DASHBOARD);
  }

  void goToDetail(Map<String, dynamic> product) {
    Get.toNamed(Routes.PRODUCT_DETAIL, arguments: product);
  }
}