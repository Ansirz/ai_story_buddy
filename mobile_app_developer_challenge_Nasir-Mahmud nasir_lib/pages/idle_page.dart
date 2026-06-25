import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notifier_test/custom_widgets/buddy_card.dart';
import 'package:notifier_test/custom_widgets/story_container.dart';
import 'package:notifier_test/providers/story_notifier.dart';
class IdlePage extends ConsumerStatefulWidget {
  const IdlePage({super.key});

  @override
  ConsumerState<IdlePage> createState() => _IdlePageState();
}

class _IdlePageState extends ConsumerState<IdlePage> {

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
            BuddyCard(),
            SizedBox(height: 8,),
            StoryContainer(),
            SizedBox(height: 8,),
          SizedBox(
            width: 350,
            child: ElevatedButton(
              
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.all(24),
                backgroundColor: Color(0xFF6F2BC2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(12)
                )
              ),
              onPressed:()=>ref.read(storyProvider.notifier).readStory(
              "Once upon a time, a clever little robot named Pip lost his shiny blue gear in the Whispering Woods...") , 
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.mic, color: Colors.white,),
                  Text("Read Me a Story",
                  style: TextStyle(
                    color: Colors.white
                  ),
                  )
                ],
              )),
          )
           
        ],
      ),
    );
  }
}