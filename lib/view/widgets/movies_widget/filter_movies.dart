import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:movieweb_app/view/models/movieModel.dart';


class MoviesFilter extends StatefulWidget {
  final List<MovieModel> topRatedMovies;
  final List<MovieModel> nowPlayingMovies;
  final List<MovieModel> popularMovies;
  final List<MovieModel> upComingMovies;
  List<MovieModel> currentMovies =[];
  int selectedFilterIndex;
  // final Function callback;

  MoviesFilter({
    super.key,
    required this.topRatedMovies,
    required this.nowPlayingMovies,
    required this.popularMovies,
    required this.upComingMovies,
    required this.currentMovies,
    this.selectedFilterIndex = 0,
    // required this.callback,
  });

  @override
  State<MoviesFilter> createState() => _MoviesFilterState();
}

class _MoviesFilterState extends State<MoviesFilter> {
  List<MovieModel> movie = [];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            // 🔹 Popular
            GestureDetector(
              onTap: () {
                setState(() {
                  widget.selectedFilterIndex = 0;
                  movie = widget.popularMovies;
                });
              },
              child: _buildFilterItem("Popular", 0),
            ),

            const SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                setState(() {
                  widget.selectedFilterIndex = 1;
                  movie = widget.nowPlayingMovies;
                });
              },
              child: _buildFilterItem("Now Playing", 1),
            ),

            const SizedBox(width: 10),

            // 🔹 Top Rated
            GestureDetector(
              onTap: () {
                setState(() {
                  widget.selectedFilterIndex = 2;
                  movie = widget.topRatedMovies;
                });
              },
              child: _buildFilterItem("Top Rated", 2),
            ),

            const SizedBox(width: 10),

            // 🔹 Upcoming
            GestureDetector(
              onTap: () {
                setState(() {
                  widget.selectedFilterIndex = 3;
                  movie = widget.upComingMovies;
                });
              },
              child: _buildFilterItem("Upcoming", 3),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable widget for filter button
  Widget _buildFilterItem(String text, int index) {
    final bool isSelected = widget.selectedFilterIndex == index;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade800),
        borderRadius: BorderRadius.circular(8),
        color: isSelected ? Colors.yellow.withOpacity(0.2) : Colors.transparent,
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: isSelected ? Colors.yellow : Colors.white,
        ),
      ),
    );
  }
}
