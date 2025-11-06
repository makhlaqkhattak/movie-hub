
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movieweb_app/view/widgets/movies.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [const SizedBox(
          height: 15,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextButton(
                onPressed: (){
                  context.go('/');
                },
                child: const Text("Home",style: TextStyle(color: Colors.yellow,fontWeight: FontWeight.bold),)
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextButton(
                onPressed: (){
                  context.go('/MoviesScreen');
                },
                child: const Text("Movies",style: TextStyle(color: Colors.yellow,fontWeight: FontWeight.bold),)
            ),
          ),
        ],
      ),
    );
  }
}
