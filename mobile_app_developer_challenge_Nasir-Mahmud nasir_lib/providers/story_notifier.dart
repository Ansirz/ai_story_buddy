import 'package:flutter_tts/flutter_tts.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'story_notifier.g.dart';
enum StoryState{
  idle,
  loadingAudio,
  playingAudio,
  revealQuiz,
  successful
}
@riverpod
class StoryNotifier extends _$StoryNotifier{
  final _flutterTts = FlutterTts();

 @override
  StoryState build(){
_initTts();
    return StoryState.idle;
  }
  void _initTts() {
  
    _flutterTts.setStartHandler((){
      state = StoryState.playingAudio;
    });
    _flutterTts.setCompletionHandler((){
      state = StoryState.revealQuiz;
    });
    
  }
Future<void> readStory(String story) async{
  _flutterTts.setSpeechRate(0.8);
_flutterTts.setPitch(15);

  state = StoryState.loadingAudio;
  try {
   
    _flutterTts.speak(story);
  }
  catch(e){
    state = StoryState.idle;
  }
} 
void quizSuccessful(){
  state = StoryState.successful;
}
void resetStory(){
  state = StoryState.idle;
}
}