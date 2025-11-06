import 'package:flutter/material.dart';
import 'package:movieweb_app/view/models/movieModel.dart';

class NowPlayingList extends StatelessWidget {
  final List<MovieModel> nowPlayingMovies;
  const NowPlayingList({super.key, required this.nowPlayingMovies, });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
        physics: const AlwaysScrollableScrollPhysics(),
      itemCount: nowPlayingMovies.length,
        itemBuilder: (context, index) {
          final movie = nowPlayingMovies[index];
          return ListTile(
              leading: Image.network(
                "http://image.tmdb.org/t/p/w500${movie.posterPath}",
                width: 80,
                height: 120,
                fit: BoxFit.cover,
              ),
            title: Text(
              movie.title,style: const TextStyle(
              color: Colors.yellow,
            ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              movie.overview,style: const TextStyle(color: Colors.yellow),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
            ),
            onTap: () {}
          );
        },
    );
  }
}
