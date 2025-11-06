import 'package:flutter/material.dart';
import 'package:movieweb_app/view/Home_widgets/custom%20carousel%20slider.dart';
import 'package:movieweb_app/view/Home_widgets/now_playing_list.dart';
import 'package:movieweb_app/view/Home_widgets/papularmovies.dart';
import 'package:movieweb_app/view/models/movieModel.dart';
import 'package:movieweb_app/view/services/movies_services.dart';
import 'package:movieweb_app/view/widgets/skeleton/carousel%20skeleton.dart';
import 'package:movieweb_app/view/widgets/customDrawer.dart';
import 'package:movieweb_app/view/widgets/customNaviBar.dart';
import 'package:movieweb_app/view/widgets/skeleton/footer.dart';
import 'package:movieweb_app/view/widgets/skeleton/nowPlaying_skeleton.dart';
import 'package:movieweb_app/view/widgets/skeleton/papularMovies_Skeleton.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<MovieModel> _topRatedMovies = [];
  List<MovieModel> _nowPlayingMovies = [];
  List<MovieModel> _popularMovies =[];
  bool _isLoading = true;
  @override
  void initState() {
    super.initState();
    getData();

  }
  getData()async{
    MovieServices movieServices = MovieServices();
_topRatedMovies = await MovieServices().fetchTopRatedMovies();
_nowPlayingMovies = await MovieServices().fetchNowPlayingMovies();
_popularMovies =await MovieServices().fetchPopular();
setState(() {
  _isLoading =false;
});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CUstomNaviBar(),
      drawer: const CustomDrawer(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              height: 20,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Text(
                "Top Rated Movies",
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: _isLoading ? const CarouselSkeleton() :
                      CustomCarouselSlider(topRatedMovies: _topRatedMovies,),
                    )),
                const SizedBox(
                  width: 20,
                ),
                Flexible(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Text(
                          "Now Playing",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      SizedBox(
                        height: 470,
                        width: 350,
                        child: _isLoading ? const NowPlayingSkeleton():
                        NowPlayingList(nowPlayingMovies: _nowPlayingMovies
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 15,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 8),
              child: Text(
                "Explore Movies Skeleton",
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            //popular movies
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: _isLoading ? LayoutBuilder(
                builder: (context, constraints) {
                  double gridHeight = (constraints.maxWidth / 5) * 1.25 * 3;
                  return SizedBox(
                    height: gridHeight,
                    child: const PopularMovie(),
                  );
                },
              )
                  :LayoutBuilder(
                builder: (context, constraints) {
                  double gridHeight = (constraints.maxWidth / 5) * 1.25 * (_popularMovies.length / 5 );
                  return SizedBox(
                    height: gridHeight,
                    child: MoviesGridView(movies: _popularMovies,),
                  );
                },
              ),
              ),
            const Footer(),
            Center(
              child: Wrap(
                spacing: 16,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "About Us",
                      style: TextStyle(
                        color: Colors.grey[400],
                      ),
                    ),
                  ),
                  TextButton(onPressed: (){}, child: Text("Privacy Policy",style: TextStyle(color: Colors.grey[400],),),),
                  TextButton(onPressed: (){}, child: Text("Term of services",style: TextStyle(color: Colors.grey[400],),),),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
