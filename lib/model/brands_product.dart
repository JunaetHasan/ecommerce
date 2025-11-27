import 'package:flutter/material.dart';

class BrandsProduct {
  final String image;
  final String title;
  final IconData icon;
  final String text;

  BrandsProduct({
    required this.image,
    required this.title,
    required this.icon,
    required this.text,
  });
  static List<BrandsProduct> products = [
    BrandsProduct(
        image: 'assets/brands/adidas.jpg',
        title: 'Adidas',
        icon: Icons.verified,
        text: 'Product 121'
    ),
    BrandsProduct(
        image: 'assets/brands/apple.jpg',
        title: 'Apple',
        icon: Icons.verified,
        text: 'Product 101'
    ),
    BrandsProduct(
        image: 'assets/brands/bata.png',
        title: 'Bata',
        icon: Icons.verified,
        text: 'Product 141'
    ),
    BrandsProduct(
        image: 'assets/brands/bloody.png',
        title: 'Bloody',
        icon: Icons.verified,
        text: 'Product 131'
    ),
    BrandsProduct(
        image: 'assets/brands/breakout.jpg',
        title: 'Break Out',
        icon: Icons.verified,
        text: 'Product 171'
    ),
    BrandsProduct(
        image: 'assets/brands/dari_mooch.png',
        title: 'Dari Much',
        icon: Icons.verified,
        text: 'Product 121'
    ),
    BrandsProduct(
        image: 'assets/brands/hp.jpg',
        title: 'HP',
        icon: Icons.verified,
        text: 'Product 41'
    ),
    BrandsProduct(
        image: 'assets/brands/interwood.jpeg',
        title: 'Interwood',
        icon: Icons.verified,
        text: 'Product 100'
    ),
    BrandsProduct(
        image: 'assets/brands/j..png',
        title: 'J',
        icon: Icons.verified,
        text: 'Product 001'
    ),
    BrandsProduct(
        image: 'assets/brands/ndure.png',
        title: 'Ndure',
        icon: Icons.verified,
        text: 'Product 121'
    ),
    BrandsProduct(
        image: 'assets/brands/nike.png',
        title: 'Nike',
        icon: Icons.verified,
        text: 'Product 161'
    ),
    BrandsProduct(
        image: 'assets/brands/north_star.jpg',
        title: 'North Star',
        icon: Icons.verified,
        text: 'Product 220'
    ),
    BrandsProduct(
        image: 'assets/brands/polo.png',
        title: 'Polo',
        icon: Icons.verified,
        text: 'Product 111'
    ),

  ];
}
