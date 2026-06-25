import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:notifier_test/providers/story_notifier.dart';
class CongratulationsPage extends ConsumerStatefulWidget {
  const CongratulationsPage({super.key});

  @override
  ConsumerState<CongratulationsPage> createState() => _CongratulationsPageState();
}

class _CongratulationsPageState extends ConsumerState<CongratulationsPage> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 16,),
            Text(
              "Congratulations!!",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18
              ),
            ),
            RepaintBoundary(
              child: Lottie.asset(
                height: 400,
                "assets/animations/Confetti.json"),
            ),
          
            ElevatedButton(
                
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.all(24),
                  backgroundColor: Color(0xFF6F2BC2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12)
                  )
                ),
                onPressed:()=>  ref.read(storyProvider.notifier).resetStory(), 
                child:
                   
                    Text("Restart",
                    style: TextStyle(
                      color: Colors.white
                    ),
                    )
                  
        )],
        ),
      ),
    );
  }
}