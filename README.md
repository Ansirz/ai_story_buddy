Why Flutter
I used flutter because it allows for cross-platform production and uses Object-Oriented Programming which makes building apps more manageable.
Audio to Quiz Transition
I used a Notifier to manage the following states (idle, loadingAudio, playingAudio, revealQuiz, success). The moment the audio player starts, a listener triggers a state change to quizReady. The UI is watching this state, so it instantly swaps the screen from the robot reading to the quiz options.

Data-Driven Quiz
I parsed a JSON file and created a QuestionModel with a .fromMap method. This ensures that even if the number of options change, the code will adapt seamlessly.

Errors & Audio Loading
Wrapped the audio setup in a try-catch block. While it's loading, it shows a quick loader screen. If the internet drops or it fails, the app catches the error, stays alive, and shows an error message with a retry button instead of just crashing.

Mid-Range Android Tweaks
Kept the widget tree flat (no crazy deep nesting) so cheap processors don't have to struggle to calculate layouts.

