import 'package:ecommerce_app_yt/state_holder/main_nav_controller.dart';
import 'package:get/get.dart';

class StateHolderBinder extends Bindings {
  @override
  void dependencies() {
   Get.put(MainNavController());

  }

}