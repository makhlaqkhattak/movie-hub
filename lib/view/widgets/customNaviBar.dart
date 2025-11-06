import 'package:flutter/material.dart';
import 'package:movieweb_app/view/widgets/CustomTextFiled.dart';

class CUstomNaviBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.yellow,
            ),
            onPressed: () {},
            child: const Text(
              "TMDB",
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          const CustomTextFiled(),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56.0);
}
