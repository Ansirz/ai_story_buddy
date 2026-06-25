import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notifier_test/models/question_model.dart';
import 'package:notifier_test/services/question_json_parser.dart';

final questionParser = Provider((ref)=> QuestionJsonParser());
final questionModelProvider = FutureProvider<List<QuestionModel>>((ref){
  final questionParserWatcher = ref.watch(questionParser);
  return questionParserWatcher.parseJson("assets/Json/question.json");
});