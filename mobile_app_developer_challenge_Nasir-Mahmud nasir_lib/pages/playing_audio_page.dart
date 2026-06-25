import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
class PlayingAudioPage extends StatelessWidget {
  const PlayingAudioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
       RepaintBoundary(child: Lottie.asset("assets/animations/Pip.json")),
       Text(
        "Pip is reading",
        style: TextStyle(
          color: Colors.white
        ),
       )

      ],
    );
  }
}