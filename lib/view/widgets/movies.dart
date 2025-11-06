import 'package:flutter/material.dart';
import 'package:movieweb_app/view/models/movieModel.dart';
import 'package:movieweb_app/view/services/movies_services.dart';
import 'package:movieweb_app/view/widgets/customDrawer.dart';
import 'package:movieweb_app/view/widgets/customNaviBar.dart';
import 'package:movieweb_app/view/widgets/movies_widget/filter_movies.dart';

class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key});

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {
  List<MovieModel> _topRatedMovies = [];
  List<MovieModel> _nowPlayingMovies = [];
  List<MovieModel> _popularMovies = [];
  List<MovieModel> _upComingMovies = [];
  List<MovieModel> _currentMovies = [];
  int selectedMoviesFilter = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    getData();
  }

  getData() async {
    MovieServices movieServices = MovieServices();
    _topRatedMovies = await MovieServices().fetchTopRatedMovies();
    _nowPlayingMovies = await MovieServices().fetchNowPlayingMovies();
    _popularMovies = await MovieServices().fetchPopular();
    _upComingMovies = await MovieServices().fetchUpcomingMovies();

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: CUstomNaviBar(),
      body: MoviesFilter(
        topRatedMovies: _topRatedMovies,
        popularMovies: _popularMovies,
        upComingMovies: _upComingMovies,
        nowPlayingMovies: _nowPlayingMovies,
        currentMovies: _currentMovies,
        selectedFilterIndex: selectedMoviesFilter,
      ),
    );
  }

}
