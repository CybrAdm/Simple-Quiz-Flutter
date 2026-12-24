# Football Quiz

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)
![State](https://img.shields.io/badge/State-Cubit-13B9FD?style=flat-square)

A ten-question football quiz built in Flutter to practise state management with Cubit. All quiz logic lives in the Cubit, and the widgets only react to state.

<p align="center">
  <img src="docs/question.png" width="250" alt="A quiz question" />
  <img src="docs/answer.png" width="250" alt="A wrong answer in red, with the correct one in green" />
</p>

## Features

- Shows question progress and a live score
- Marks the correct answer in green and a wrong choice in red
- Locks the question after the first answer
- Shows the final score, with an option to restart

## How the state works

`QuestionCubit` exposes a `QuestionState`:

| Field | Type | Meaning |
|---|---|---|
| `questionIndex` | `int` | Current question |
| `answerIndex` | `int?` | Selected option, or `null` if unanswered |
| `score` | `int` | Correct answers so far |
| `status` | `bool` | Whether the last answer was correct |
| `isFinished` | `bool` | Whether the quiz is over |

| Method | What it does |
|---|---|
| `selectAnswer()` | Checks the answer and updates the score, once per question |
| `nextQuestion()` | Moves on, or ends the quiz after the last question |
| `restartQuiz()` | Resets everything |

## Getting started

**You need:** the [Flutter SDK](https://docs.flutter.dev/get-started/install) with Dart 3.12 or later.

```bash
git clone https://github.com/CybrAdm/Simple-Quiz-Flutter.git
cd Simple-Quiz-Flutter
flutter pub get
flutter run
```

To use your own questions, edit the `questions` list in [`lib/text_cubit/text_cubit.dart`](lib/text_cubit/text_cubit.dart).

## Acknowledgements

Built during the **RoboTech FCIS Flutter Summer Training '26** at the Faculty of Computer and Information Sciences, Ain Shams University. The original brief is in [`Flutter_Quiz_Task.pdf`](Flutter_Quiz_Task.pdf).

## Author

**Adam Ahmed Abdelbaset** · [GitHub](https://github.com/CybrAdm) · [LinkedIn](https://linkedin.com/in/adamahmed6)
