

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animator/flutter_animator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notifier_test/providers/question_model_provider.dart';
import 'package:notifier_test/providers/story_notifier.dart';
class QuizPage extends ConsumerStatefulWidget {

  const QuizPage({
    super.key,
  
    });

  @override
  ConsumerState<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends ConsumerState<QuizPage> {
    final GlobalKey<AnimatorWidgetState> _shakekey = GlobalKey<AnimatorWidgetState>();
   String selectedOption = "";
  @override
  Widget build(BuildContext context) {
    final questionModelWatcher = ref.watch(questionModelProvider);
  return questionModelWatcher.when(
    data: (data){
      return Expanded(
        child: ListView.builder(
          itemCount: data.length,
            itemBuilder: (context, index){
          final questionModel = data[index];
         return Shake(
            
        preferences: AnimationPreferences(
          duration: Duration(
            milliseconds: 700
          ),
          autoPlay: AnimationPlayStates.None),
        key: _shakekey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
          
            children: [
              Center(
                child: Text(
                  questionModel.question,
            style: TextStyle(
              color: Colors.white,
                fontSize: 18
            ),
                  ),
              ),
              SizedBox(height: 24,),
            ...questionModel.options.asMap().entries.map((entry){
              final String optionText = entry.value;
             
              return  SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF6F2BC2),
                      padding: EdgeInsets.all(24),
                      shape: RoundedRectangleBorder(
                      
                        borderRadius: BorderRadius.circular(16)
                      ),
                      
                      ),
                          onPressed: (){
                            setState(() {
                      selectedOption = optionText;
                            });
                         if (selectedOption != questionModel.answer){
                      HapticFeedback.vibrate();
                        _shakekey.currentState?.forward();
                    }
                     else{
                      ref.read(storyProvider.notifier).quizSuccessful();          
                    }
                            
                          
                          }, child: Text(optionText,
                          style: TextStyle(
                            color: Colors.white,
                          
                          ),)),
                  SizedBox(height: 24,)
                  ],
                ),
              );
              
            })
            ],
          ),
        ),
            );
            }),
      );
    },
    error: (err, _) => throw Exception(err.toString()),
    loading: () => CircularProgressIndicator(color: Colors.white,),
    );
   
  }
}