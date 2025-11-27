import 'package:flutter/material.dart';

class PopularCategoryData {
  final int discountPrice;
   bool isFavorite;
  final String imageUrl;
  final String title;
  final String bandText;
  final IconData icon;
  final IconData iconAdd;
  final int price;

  PopularCategoryData(  {
    required this.discountPrice,
    required this.isFavorite,
    required this.imageUrl,
    required this.title,
    required this.bandText,
    required this.icon,
    required this.iconAdd,
    required this.price,
  });

  static List<PopularCategoryData> categoryData = [
    PopularCategoryData(
      discountPrice: 20,
     // discountPrice: '20%',
      isFavorite: true,
      imageUrl: 'assets/product/product 1.png',
      title: 'Pent and Shoes',
      bandText: 'Dennim',
      icon: Icons.verified,
      iconAdd:Icons.add,
      price: 120 ,
    ),
    PopularCategoryData(
      discountPrice: 22,
      // discountPrice: '20%',
      isFavorite: true,
      imageUrl: 'assets/product/product 2.png',
      title: 'Basket Ball',
      bandText: 'DEER',
      icon: Icons.verified,
      iconAdd:Icons.add,
      price: 300 ,
    ),
    PopularCategoryData(
      discountPrice: 20,
      // discountPrice: '20%',
      isFavorite: true,
      imageUrl: 'assets/product/product 3.png',
      title: 'iPhone 17 pro',
      bandText: 'iPhone',
      icon: Icons.verified,
      iconAdd:Icons.add,
      price: 520 ,
    ),
    PopularCategoryData(
      discountPrice: 10,
      // discountPrice: '20%',
      isFavorite: true,
      imageUrl: 'assets/product/product 4 1.png',
      title: 'iPhone X',
      bandText: 'iPhone',
      icon: Icons.verified,
      iconAdd:Icons.add,
      price: 320 ,
    ),
    PopularCategoryData(
      discountPrice: 17,
      // discountPrice: '20%',
      isFavorite: true,
      imageUrl: 'assets/product/product 5.png',
      title: 'Floral Affair',
      bandText: 'Perfume',
      icon: Icons.verified,
      iconAdd:Icons.add,
      price: 120 ,
    ),
    PopularCategoryData(
      discountPrice: 19,
      // discountPrice: '20%',
      isFavorite: true,
      imageUrl: 'assets/product/product 6.png',
      title: 'Foog perfume',
      bandText: 'Perfume',
      icon: Icons.verified,
      iconAdd:Icons.add,
      price: 110 ,
    ),
    PopularCategoryData(
      discountPrice: 19,
      // discountPrice: '20%',
      isFavorite: true,
      imageUrl: 'assets/product/product 7.png',
      title: 'Foog perfume',
      bandText: 'Perfume',
      icon: Icons.verified,
      iconAdd:Icons.add,
      price: 180 ,
    ),
    PopularCategoryData(
      discountPrice: 9,
      // discountPrice: '20%',
      isFavorite: true,
      imageUrl: 'assets/product/product 8.png',
      title: 'Foog perfume',
      bandText: 'Perfume',
      icon: Icons.verified,
      iconAdd:Icons.add,
      price: 280 ,
    ),
    PopularCategoryData(
      discountPrice: 30,
      // discountPrice: '20%',
      isFavorite: true,
      imageUrl: 'assets/product/product 9.png',
      title: 'Muja',
      bandText: 'Lotto',
      icon: Icons.verified,
      iconAdd:Icons.add,
      price: 8 ,
    ),
    PopularCategoryData(
      discountPrice: 50,
      // discountPrice: '20%',
      isFavorite: true,
      imageUrl: 'assets/product/product 10.png',
      title: 'Converts',
      bandText: 'Lotto',
      icon: Icons.verified,
      iconAdd:Icons.add,
      price: 100,
    ),
  ];
}
