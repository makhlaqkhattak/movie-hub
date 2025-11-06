import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movieweb_app/view/home.dart';
import 'package:movieweb_app/view/widgets/movies.dart';

void main() {
  runApp(  const MovieApplication());
}

class MovieApplication extends StatefulWidget {
  const MovieApplication({super.key});

  @override
  State<MovieApplication> createState() => _MovieApplicationState();
}

class _MovieApplicationState extends State<MovieApplication> {
  final GoRouter _router = GoRouter(routes: [
    GoRoute(path: '/', builder: (context, state) => const HomePage(),),
    GoRoute(path: '/MoviesScreen', builder: (context, state) => const MoviesScreen(),),
  ]
  );
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'TMDB Movie App',
      theme: ThemeData.dark(),
      routerConfig: _router,

    );
  }
}
