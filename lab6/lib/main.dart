import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestionIndex = 0;
  int score = 0;

  // Danh sách câu hỏi
  final List<Map<String, Object>> questions = [
    {
      'question': 'Flutter là một framework của Google?',
      'answer': true,
    },
    {
      'question': 'Dart là ngôn ngữ lập trình chính của Flutter?',
      'answer': true,
    },
    {
      'question': 'Flutter chỉ chạy trên Android?',
      'answer': false,
    },
    {
      'question': 'StatefulWidget không thể thay đổi trạng thái?',
      'answer': false,
    },
    {
      'question': 'Hot Reload giúp tăng tốc quá trình phát triển Flutter?',
      'answer': true,
    },
  ];

  void checkAnswer(bool userAnswer) {
    bool correctAnswer = questions[currentQuestionIndex]['answer'] as bool;

    if (userAnswer == correctAnswer) {
      score++;
    }

    setState(() {
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
      } else {
        // Hiển thị dialog kết quả
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Quiz Completed!'),
            content: Text('Your score: $score / ${questions.length}'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  resetQuiz();
                },
                child: const Text('Restart'),
              ),
            ],
          ),
          barrierDismissible: false,
        );
      }
    });
  }

  void resetQuiz() {
    setState(() {
      score = 0;
      currentQuestionIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz App'),
        backgroundColor: Colors.blueGrey[900],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Question ${currentQuestionIndex + 1} / ${questions.length}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              questions[currentQuestionIndex]['question'] as String,
              style: const TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => checkAnswer(true),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(double.infinity, 50)),
              child: const Text('True', style: TextStyle(fontSize: 20)),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => checkAnswer(false),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: const Size(double.infinity, 50)),
              child: const Text('False', style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}
