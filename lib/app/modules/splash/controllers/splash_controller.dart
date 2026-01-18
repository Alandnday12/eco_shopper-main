import 'package:eco_shopper/app/routes/app_pages.dart';
import 'package:eco_shopper/controllers/global_store_controller.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  final GlobalStoreController global = Get.find();

  void selectPersona(String id) {
    global.login(id);
    Get.offNamed(Routes.HOME);
  }
}
