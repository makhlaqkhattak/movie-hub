import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CarouselSkeleton extends StatefulWidget {
  const CarouselSkeleton({super.key});

  @override
  State<CarouselSkeleton> createState() => _CarouselSkeletonState();
}

class _CarouselSkeletonState extends State<CarouselSkeleton> {
  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: CarouselSlider(
        items: List.generate(5, (index) {
          return Builder(
            builder: (BuildContext) {
              return Container(
                color: Colors.grey[800],
              );
            },
          );
        }),
        options: CarouselOptions(
            height: 500,
            animateToClosest: true,
            aspectRatio: 16 / 9,
            autoPlay: true,
            autoPlayAnimationDuration: const Duration(seconds: 1),
            autoPlayCurve: Curves.fastOutSlowIn,
            pageSnapping: true,
            enlargeCenterPage: true,
            viewportFraction: 1.0),
      ),
    );
  }
}
