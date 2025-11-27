import 'package:ecommerce_app_yt/path_etc/image_path.dart';


class CategoryProduct {
  final String title;
  final String imageUrl;

  CategoryProduct({required this.title, required this.imageUrl});

  static List<CategoryProduct> categoryProduct = [
    CategoryProduct(title: "Lamp", imageUrl: ImageUrl.lamp),
    CategoryProduct(title: "Perfume", imageUrl: ImageUrl.perfume),
    CategoryProduct(title: "Shirt", imageUrl: ImageUrl.shrit),
    CategoryProduct(title: "Shorts", imageUrl: ImageUrl.shorts),
    CategoryProduct(title: "Sports", imageUrl: ImageUrl.sports),
    CategoryProduct(title: "Shoes", imageUrl: ImageUrl.shoes),
  ];
}
