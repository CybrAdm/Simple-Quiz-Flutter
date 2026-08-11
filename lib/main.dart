import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'text_cubit/text_cubit.dart';
import 'text_cubit/text_state.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BlocProvider(
        create: (context) => QuestionCubit(),
        child: const MyHomePage(title: 'Flutter Quiz Page'),
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuestionCubit, QuestionState>(builder: (context, state) {

      if (state.isFinished) {
        return Scaffold(
          appBar: AppBar(title: Text(title)),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Quiz Finished!",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Text("Score: ${state.score} / ${context.read<QuestionCubit>().questions.length}",
                  style: TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => context.read<QuestionCubit>().restartQuiz(),
                  child: Text("Restart Quiz"),
                ),
              ],
            ),
          ),
        );
      }

      return Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Question: ${state.questionIndex + 1} / ${context.read<QuestionCubit>().questions.length}"),
              Text("Score: ${state.score}"),
              const SizedBox(height: 16),
              Text(context.read<QuestionCubit>().questions[state.questionIndex].question,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              const SizedBox(height: 16),
              InkWell(
                onTap: () => context.read <QuestionCubit>().selectAnswer(answerIndex: 0),
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                color: state.answerIndex == null
                    ? Colors.grey
                    : (0 == context.read<QuestionCubit>().questions[state.questionIndex].correctAnswerIndex
                        ? Colors.green
                        : (state.answerIndex == 0 ? Colors.red : Colors.grey)),
                  borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(context.read<QuestionCubit>().questions[state.questionIndex].answers[0],
                  textAlign: TextAlign.center,
                ))),
              const SizedBox(height: 16),

              InkWell(
                onTap: () => context.read <QuestionCubit>().selectAnswer(answerIndex: 1),
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                  color: state.answerIndex == null
                    ? Colors.grey
                    : (1 == context.read<QuestionCubit>().questions[state.questionIndex].correctAnswerIndex
                        ? Colors.green
                        : (state.answerIndex == 1 ? Colors.red : Colors.grey)),
                  borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(context.read<QuestionCubit>().questions[state.questionIndex].answers[1],
                  textAlign: TextAlign.center,
                ))),
              const SizedBox(height: 16),

              InkWell(
                onTap: () => context.read <QuestionCubit>().selectAnswer(answerIndex: 2),
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                  color: state.answerIndex == null
                    ? Colors.grey
                    : (2 == context.read<QuestionCubit>().questions[state.questionIndex].correctAnswerIndex
                        ? Colors.green
                        : (state.answerIndex == 2 ? Colors.red : Colors.grey)),
                  borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(context.read<QuestionCubit>().questions[state.questionIndex].answers[2],
                  textAlign: TextAlign.center,
                ))),
              const SizedBox(height: 16),

              InkWell(
                onTap: () => context.read <QuestionCubit>().selectAnswer(answerIndex: 3),
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                  color: state.answerIndex == null
                    ? Colors.grey
                    : (3 == context.read<QuestionCubit>().questions[state.questionIndex].correctAnswerIndex
                        ? Colors.green
                        : (state.answerIndex == 3 ? Colors.red : Colors.grey)),
                  borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(context.read<QuestionCubit>().questions[state.questionIndex].answers[3],
                  textAlign: TextAlign.center,
                ))),
              const SizedBox(height: 16),
              if (state.answerIndex != null)
                ElevatedButton(
                  onPressed: () => context.read<QuestionCubit>().nextQuestion(),
                  child: Text("Next Question"),
                ),
            ],
          ),
        ),
      );
    });
  }
}