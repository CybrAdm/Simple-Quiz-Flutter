import 'package:flutter_bloc/flutter_bloc.dart';
import 'text_state.dart';
class QuestionCubit extends Cubit<QuestionState> {
  QuestionCubit() : super(QuestionState(answerIndex: null, questionIndex: 0, score: 0, status: false ,isFinished: false));


  List<Questions> questions = [
    Questions(
      question: "Which player scored the fastest hat-trick in the Premier League?",
      answers: ["Sadio Mane", "Mohamed Salah", "Harry Kane", "Alan Shearer"],
      correctAnswerIndex: 0
    ),
    Questions(
      question: "With 260 goals, who is the Premier League's all-time top scorer?",
      answers: ["Garry Neville", "Peter Crouch", "Harry Kane", "Alan Shearer"],
      correctAnswerIndex: 3
    ),
    Questions(
      question: "Which team won the first Premier League title?",
      answers: ["Liverpool", "Manchester United", "Nottingham Forest", "Arsenal"],
      correctAnswerIndex: 1
    ),
    Questions(
      question: "With 202 clean sheets, which goalkeeper has the best record in the Premier League?",
      answers: ["Peter Cech", "David De Gea", "Hugo Lloris", "Allison Becker"],
      correctAnswerIndex: 0
    ),
    Questions(
      question: "Which country has won the most FIFA World Cup titles?",
      answers: ["Germany", "Argentina", "Brazil", "Italy"],
      correctAnswerIndex: 2
),
    Questions(
      question: "Who won the Ballon d'Or in 2022?",
      answers: ["Lionel Messi", "Karim Benzema", "Kylian Mbappe", "Robert Lewandowski"],
      correctAnswerIndex: 1
    ),
    Questions(
      question: "Which club has won the most UEFA Champions League titles?",
      answers: ["AC Milan", "Bayern Munich", "Real Madrid", "Liverpool"],
      correctAnswerIndex: 2
    ),
    Questions(
      question: "Who is known as 'CR7'?",
      answers: ["Cristiano Ronaldo", "Carlos Ramirez", "Carlos Rodriguez", "Cesc Fabregas"],
      correctAnswerIndex: 0
    ),
    Questions(
      question: "Which country won the 2022 FIFA World Cup in Qatar?",
      answers: ["France", "Brazil", "Argentina", "Croatia"],
      correctAnswerIndex: 2
    ),
    Questions(
      question: "Who holds the record for most goals in a single Premier League season?",
      answers: ["Mohamed Salah", "Erling Haaland", "Sergio Aguero", "Thierry Henry"],
      correctAnswerIndex: 1
    ),
  ];


  selectAnswer({required int answerIndex})
  {
    if(state.answerIndex != null)
    {
      return;
    }
    if(answerIndex == questions[state.questionIndex].correctAnswerIndex)
    {
      emit(QuestionState(answerIndex: answerIndex, questionIndex: state.questionIndex, score: state.score + 1, status: true, isFinished: state.isFinished));
    }
    else
    {
      emit(QuestionState(answerIndex: answerIndex, questionIndex: state.questionIndex, score: state.score, status: false, isFinished: state.isFinished));
    }
  }

  nextQuestion()
  {
    if(state.questionIndex < questions.length - 1)
    {
      emit(QuestionState(answerIndex: null, questionIndex: state.questionIndex + 1, score: state.score, status: state.status, isFinished: state.isFinished));
    }
    else
    {
      emit(QuestionState(answerIndex: null, questionIndex: state.questionIndex, score: state.score, status: state.status, isFinished: true));
    }
  }

  restartQuiz()
  {
    emit(QuestionState(answerIndex: null, questionIndex: 0, score: 0, status: false, isFinished: false));
  }

}
class Questions {
    final String question;
    final List<String> answers;
    final int correctAnswerIndex;

    Questions({required this.question, required this.answers, required this.correctAnswerIndex});
  }

  