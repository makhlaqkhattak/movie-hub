
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NowPlayingSkeleton extends StatefulWidget {
  const NowPlayingSkeleton({super.key});

  @override
  State<NowPlayingSkeleton> createState() => _NowPlayingSkeletonState();
}

class _NowPlayingSkeletonState extends State<NowPlayingSkeleton> {
  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
        child: ListView.builder(
      shrinkWrap: true,
      itemCount: 8,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Container(
            color: Colors.grey,
            height: 120,
            width: 80,
          ),
          title: Container(
            color: Colors.grey[800],
            height: 20,
          ),
          subtitle: Container(
            color: Colors.grey[800],
          ),
          horizontalTitleGap: 40,
        );
      },
    ));
  }
}
