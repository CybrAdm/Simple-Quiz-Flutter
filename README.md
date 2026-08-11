# Flutter Quiz App — State Management with Cubit (flutter_bloc)

## Mini Project

A small interactive Flutter quiz application built to practice **Cubit-based state management** using the `flutter_bloc` package.

- **Estimated Time:** 1 Day
- **Prerequisites:** Basic Dart syntax, Flutter widgets, and an introductory understanding of state management.

---

## 1. Project Overview

This project presents the user with multiple-choice questions, checks their selected answer, and reports whether it was correct or wrong.

The app is structured using the **Cubit** pattern so that all quiz logic (score, current question, answer status) lives outside the UI — widgets simply react to state changes.

---

## 2. Functional Requirements

### 2.1 Display the Question
- Show one question at a time on the screen.
- Include a progress counter (e.g. `Question 1 / 4`).

### 2.2 Multiple Choice Answers
- Provide at least 3 selectable answer options per question (this project uses 4).
- Options are presented as tappable widgets (buttons or list tiles).

### 2.3 Answer Feedback
When the user selects an option:
- Determine whether the selected option matches the correct answer.
- Highlight the correct option in **green**.
- If the user picked a wrong option, highlight their selection in **red**.
- Display a clear result message: `Correct` or `Wrong`.
- Disable further selection on that question once it has been answered.

### 2.4 Reset / Try Again
- After the quiz ends, show the final score and a **Reset Quiz** button.
- Tapping it clears the score and answer state and restarts from the first question.

---

## 3. State Management (Cubit) Design

The app is structured around a `QuizCubit` that exposes an immutable `QuizState`.

### State Fields

| Field                | Type           | Description                                   |
|----------------------|----------------|------------------------------------------------|
| `currentIndex`       | `int`          | Index of the question currently shown           |
| `score`              | `int`          | Number of correctly answered questions          |
| `status`             | `AnswerStatus` | `unanswered` / `correct` / `wrong`              |
| `selectedOptionIndex`| `int?`         | Which option the user tapped                    |
| `isFinished`         | `bool`         | Whether the quiz has reached the end            |

### 3.1 Cubit Methods

- **`selectAnswer(int index)`** — evaluates the tapped option and emits correct/wrong state plus updated score.
- **`nextQuestion()`** — advances to the next question, or marks the quiz finished if it was the last one.
- **`resetQuiz()`** — emits a fresh initial state to restart the quiz.

---

## 4. The Application Entry Point (`main` function)

1. Create a list of `Question` objects (text, options, correct answer index) to act as the quiz bank.
2. Wrap the app's root widget with a `BlocProvider` that creates the `QuizCubit`.
3. Use a `BlocBuilder` to rebuild the question screen whenever the state changes.
4. Show the result screen (score + Reset Quiz button) once `isFinished` is `true`.

> **Hint:** Keep all scoring and answer-checking logic inside the Cubit — widgets should only read state and call Cubit methods, never compute correctness themselves.

---

## 5. Getting Started

### Prerequisites
- [Flutter SDK](https://flutter.dev/docs/get-started/install) installed
- `flutter_bloc` package added to `pubspec.yaml`

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_bloc: ^8.1.3
```

### Installation

```bash
git clone <repository-url>
cd <project-folder>
flutter pub get
flutter run
```

---

## 6. Suggested Project Structure

```
lib/
├── main.dart
├── cubit/
│   ├── quiz_cubit.dart
│   └── quiz_state.dart
├── models/
│   └── question.dart
└── screens/
    ├── quiz_screen.dart
    └── result_screen.dart
```

---

## 7. License

This project is created for educational purposes as part of a Flutter state management mini project.
