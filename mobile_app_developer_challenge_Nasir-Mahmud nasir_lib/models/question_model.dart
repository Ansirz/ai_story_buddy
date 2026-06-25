class QuestionModel {
  final String question;
  final List<String> options;
  final String answer ;
  QuestionModel({
    required this.question,
    required this.options,
    required this.answer
  });

  factory QuestionModel.fromMap(Map<String, dynamic> map){
    return QuestionModel(
    question: map["question"] ?? "", 
    options: List<String>.from(map["options"] ?? []),
    answer: map["answer"] ?? "");
  }
}