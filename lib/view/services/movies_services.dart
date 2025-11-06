import 'package:movieweb_app/view/models/movieModel.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MovieServices {
  final baseUrl = 'https://api.themoviedb.org/3/movie/';
  final header = {
    'authorization':
    'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0YzUzZDY0N2IzOTdkNGFkYTFhZDE1MGY3YmNlMWFhYSIsIm5iZiI6MTc1OTEyOTc5OC41ODQsInN1YiI6IjY4ZGEzMGM2NmMzNjViOTcwZDUzMDhlNSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.MdOaMGDjDExnPdaSZ-WeJWsto8MlvjIo2KIYkiEMBDM',
    'accept': 'application/json',

  };
  //Top Rated Movies function index 1
  Future<List<MovieModel>> fetchTopRatedMovies() async {
    final response = await http.get(
      Uri.parse('${baseUrl}popular?language=en-US&page=1'),
      headers: header
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'];

      return results
          .map((e) => MovieModel .fromJson(e))
          .toList();
    } else {
      throw Exception("Failed to fetch data");
    }
  }
  //upcoming movies function index 2
  Future<List<MovieModel>> fetchUpcomingMovies() async {
    final response = await http.get(
      Uri.parse('${baseUrl}top_rated?language=en-US&page=1'),
        headers: header

    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'];

      return results
          .map((e) => MovieModel .fromJson(e))
          .toList();
    } else {
      throw Exception("Failed to fetch data");
    }
  }
  //now playing api function index 3
  Future<List<MovieModel>> fetchNowPlayingMovies() async {
    final response = await http.get(
      Uri.parse('${baseUrl}now_playing?language=en-US&page=1'),
        headers: header
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'];

      return results
          .map((e) => MovieModel .fromJson(e))
          .toList();
    } else {
      throw Exception("Failed to fetch data");
    }
  }
  //popular Movies function index 4
  Future<List<MovieModel>> fetchPopular() async {
    final response = await http.get(
        Uri.parse('${baseUrl}popular?language=en-US&page=1'),
        headers: header
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'];

      return results
          .map((e) => MovieModel .fromJson(e))
          .toList();
    } else {
      throw Exception("Failed to fetch data");
    }
  }





}
