import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class BannerSlider extends StatelessWidget {
  const BannerSlider({super.key});

  @override
  Widget build(BuildContext context) {

    final List<String> banners = [
      "https://images.unsplash.com/photo-1607082349566-187342175e2f",
      "https://images.unsplash.com/photo-1607082350899-7e105aa886ae",
      "https://images.unsplash.com/photo-1607082352121-fa243f3dde32",
    ];

    return CarouselSlider(
      options: CarouselOptions(
        height: 180,
        autoPlay: true,
        enlargeCenterPage: true,
      ),
      items: banners.map((image) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            image,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        );
      }).toList(),
    );
  }
}