import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:movieweb_app/view/models/movieModel.dart';

class CustomCarouselSlider extends StatelessWidget {
  final List<MovieModel> topRatedMovies;

  const CustomCarouselSlider({super.key, required this.topRatedMovies});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      items: topRatedMovies.map((MovieModel) {
        return GestureDetector(
          onTap: () {

          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12), // rounded corners
            child: Image.network(
          "http://image.tmdb.org/t/p/w500${MovieModel.backdropPath}",
            fit: BoxFit.cover,
            width: MediaQuery.sizeOf(context).width,
          ),

          ),
        );
      }).toList(),
      options: CarouselOptions(
        height: 500,
        aspectRatio: 16 / 9,
        autoPlay: true,
        autoPlayAnimationDuration: const Duration(seconds: 1),
        autoPlayCurve: Curves.fastOutSlowIn,
        enlargeCenterPage: true,
        viewportFraction: 1.0,
      ),
    );
  }
}
