import 'package:flutter_bloc/flutter_bloc.dart';

class QuestionState extends Cubit<int> {
  QuestionState({required this.answerIndex, required this.questionIndex, required this.score, required this.status, required this.isFinished}) : super(0);

  final int? answerIndex;
  final int questionIndex;
  final int score;
  final bool status;
  final bool isFinished;
}