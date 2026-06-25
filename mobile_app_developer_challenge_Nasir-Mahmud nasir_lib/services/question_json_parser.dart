import 'dart:convert';


import 'package:flutter/services.dart';
import 'package:notifier_test/models/question_model.dart';

class QuestionJsonParser {
  Future<List<QuestionModel>> parseJson(String questionJson) async{
    String jsonString = await rootBundle.loadString(questionJson);
    List<dynamic> jsonList = jsonDecode(jsonString);
    List<QuestionModel> questionModels = jsonList.map((question){
    return  QuestionModel.fromMap(question as Map<String, dynamic>);
    }).toList();
    return questionModels;
  }

}