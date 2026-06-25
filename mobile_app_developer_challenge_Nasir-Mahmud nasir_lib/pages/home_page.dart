

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notifier_test/pages/congratulations_page.dart';
import 'package:notifier_test/pages/idle_page.dart';
import 'package:notifier_test/pages/playing_audio_page.dart';
import 'package:notifier_test/pages/quiz_page.dart';
import 'package:notifier_test/providers/story_notifier.dart';
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
     String selectedOption = "";
  @override
  Widget build(BuildContext context) {
    final currentState = ref.watch(storyProvider);
  
  
    return Scaffold(
      backgroundColor: Color(0xFF36165E) ,
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(right: 8),
        backgroundColor: const Color.fromRGBO(0, 0, 0, 0),
        title: Text(
          "AI Story Buddy",
          style: TextStyle(
           
            fontWeight: FontWeight.w700,
          color: Colors.white
          ),
        ),
      leading: Icon(Icons.menu, color: Colors.white),
      actions: [
        Icon(Icons.person_sharp, color:Colors.white
            )      ],
      ),
      
       body:
      SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                switch (currentState) {
                  StoryState.idle => IdlePage() ,
                  StoryState.loadingAudio => CircularProgressIndicator(color: Colors.white),
                  StoryState.playingAudio =>PlayingAudioPage() ,
                  StoryState.revealQuiz => QuizPage(),
                  StoryState.successful => CongratulationsPage()
        
                }
            ],
          ),
        ),
      )
    );
  }
}

