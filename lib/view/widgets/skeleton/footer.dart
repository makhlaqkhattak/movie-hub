
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class Footer extends StatefulWidget {
  const Footer({super.key});

  @override
  State<Footer> createState() => _FooterState();
}

class _FooterState extends State<Footer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "© 2024 Moives TMDB Web . All right reserved",
            style: TextStyle(color: Colors.white,
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
              children: [
            IconButton(onPressed: () {},
                icon: const Icon(Icons.facebook,color: Colors.white,size: 25,),),
            IconButton(
              onPressed: () {},
              icon: const Icon(Bootstrap.instagram, color: Colors.white, size: 25),
              tooltip: 'Instagram',
            ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Bootstrap.youtube, color: Colors.white, size: 25),
                  tooltip: 'Youtube',
                ),
          ],
          ),
        ],
      ),
    );
  }
}
