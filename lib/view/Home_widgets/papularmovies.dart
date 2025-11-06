import 'package:flutter/material.dart';
import 'package:movieweb_app/view/models/movieModel.dart';

class MoviesGridView extends StatefulWidget {
  final List<MovieModel> movies;

  const MoviesGridView({super.key, required this.movies});

  @override
  State<MoviesGridView> createState() => _MoviesGridViewState();
}

class _MoviesGridViewState extends State<MoviesGridView> {
  int? _hoverIndex;

  int _getCrossAxisCount(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (width < 600) {
      return 2; // Mobile
    } else if (width < 900) {
      return 3; // Tablet
    } else if (width < 1200) {
      return 4; // Small desktop
    } else {
      return 5; // Large desktop
    }
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _getCrossAxisCount(context), // ✅ responsive
        childAspectRatio: 0.65,
      ),
      itemCount: widget.movies.length,
      itemBuilder: (BuildContext context, int index) {
        final movie = widget.movies[index];

        return MouseRegion(
          onEnter: (_) {
            setState(() {
              _hoverIndex = index;
            });
          },
          onExit: (_) {
            setState(() {
              _hoverIndex = null;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            transform: _hoverIndex == index
                ? (Matrix4.identity()
              ..scale(1.05, 1.05)
              ..translate(0, -10))
                : Matrix4.identity(),
            child: GestureDetector(
              onTap: () {},
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  color: Colors.black12,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: const BorderSide(
                      color: Colors.white,
                      width: 1,
                    ),
                  ),
                  elevation: _hoverIndex == index ? 20 : 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ✅ Poster
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8),
                          ),
                          child: Image.network(
                            "http://image.tmdb.org/t/p/w500${movie.posterPath}",
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),

                      // ✅ Movie details
                      Padding(
                        padding: const EdgeInsets.all(6.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              movie.title,
                              style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Icon(Icons.star,
                                    color: Colors.yellow, size: 16),
                                const SizedBox(width: 4),
                                Text(movie.voteAverage.toString(),
                                    style: const TextStyle(fontSize: 12)),
                                const SizedBox(width: 6),
                                Text(
                                  'Adult: ${movie.adult ? 'Yes' : 'No'}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
