import 'package:carousel_slider/carousel_controller.dart';
import 'package:get/get.dart';

class HomeBannerController extends GetxController {
static HomeBannerController get instance => Get.find();


final caroselController = CarouselSliderController();

RxInt currentIndex = 0.obs;

void onSliderChange (int index){
  currentIndex.value = index;

}
}