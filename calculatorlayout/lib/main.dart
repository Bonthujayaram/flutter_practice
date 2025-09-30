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
      // Define named routes for easier navigation
      initialRoute: '/', // The default route when the app starts
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/quiz': (context) => const QuizScreen(),
        '/result': (context) => const ResultScreen(),
      },
    );
  }
}


// 1. Welcome Screen

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Python Quiz Challenge'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to the Python Quiz!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            const Text(
              'Test your Python programming knowledge.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () {
                // Navigate to the QuizScreen and replace the current route
                Navigator.pushReplacementNamed(context, '/quiz');
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text('Start Quiz'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 2. Quiz Screen

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final List<Map<String, Object>> _questions = const [
    {
      'questionText': '1. Which keyword is used to define a function in Python?',
      'answers': ['func', 'define', 'def', 'function'],
      'correctAnswer': 'def',
    },
    {
      'questionText': '2. What is the output of `print(type(10))`?',
      'answers': ["<class 'int'>", "<class 'float'>", "<class 'str'>", "<class 'bool'>"],
      'correctAnswer': "<class 'int'>",
    },
    {
      'questionText': '3. Which of the following is an immutable data type in Python?',
      'answers': ['List', 'Dictionary', 'Set', 'Tuple'],
      'correctAnswer': 'Tuple',
    },
    {
      'questionText': '4. How do you start a single-line comment in Python?',
      'answers': ['//', '/*', '#', '--'],
      'correctAnswer': '#',
    },
    {
      'questionText': '5. What is the correct way to open a file named "data.txt" in read mode?',
      'answers': ["open('data.txt', 'w')", "open.read('data.txt')", "open('data.txt', 'r')", "file.open('data.txt')"],
      'correctAnswer': "open('data.txt', 'r')",
    },
    {
      'questionText': '6. Which method is used to add an element to the end of a list?',
      'answers': ['insert()', 'add()', 'append()', 'extend()'],
      'correctAnswer': 'append()',
    },
    {
      'questionText': '7. What does the `len()` function return?',
      'answers': ['The type of an object', 'The memory address of an object', 'The length of an object', 'The square root of a number'],
      'correctAnswer': 'The length of an object',
    },
    {
      'questionText': '8. Which statement is used for decision-making in Python?',
      'answers': ['loop', 'when', 'if', 'choose'],
      'correctAnswer': 'if',
    },
    {
      'questionText': '9. What is the purpose of the `__init__` method in a Python class?',
      'answers': ['To destroy an object', 'To initialize a new object', 'To define a class method', 'To import modules'],
      'correctAnswer': 'To initialize a new object',
    },
    {
      'questionText': '10. Which of these is NOT a valid Python loop?',
      'answers': ['for loop', 'while loop', 'do-while loop', 'nested loop'],
      'correctAnswer': 'do-while loop',
    },
  ];

  int _questionIndex = 0;
  String? _selectedAnswer;
  final Map<int, String> _userAnswers = {};
  int _score = 0;

  void _answerQuestion(String answer) {
    setState(() {
      _selectedAnswer = answer;
      _userAnswers[_questionIndex] = answer;
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_questionIndex < _questions.length - 1) {
        _questionIndex++;
        _selectedAnswer = _userAnswers[_questionIndex];
      } else {
        // Quiz is finished, calculate score and navigate to ResultScreen
        _calculateScore();
        Navigator.pushReplacementNamed(
          context,
          '/result',
          arguments: {
            'score': _score,
            'totalQuestions': _questions.length,
          },
        );
      }
    });
  }

  void _previousQuestion() {
    setState(() {
      if (_questionIndex > 0) {
        _questionIndex--;
        _selectedAnswer = _userAnswers[_questionIndex];
      }
    });
  }

  void _calculateScore() {
    _score = 0;
    for (int i = 0; i < _questions.length; i++) {
      if (_userAnswers.containsKey(i) &&
          _userAnswers[i] == _questions[i]['correctAnswer']) {
        _score++;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Python Quiz'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _questions[_questionIndex]['questionText'] as String,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ...(_questions[_questionIndex]['answers'] as List<String>)
                .map((answer) {
              return RadioListTile<String>(
                title: Text(answer),
                value: answer,
                groupValue: _selectedAnswer,
                onChanged: (String? value) {
                  if (value != null) {
                    _answerQuestion(value);
                  }
                },
                activeColor: Colors.blueAccent,
              );
            }).toList(),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(16.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _questionIndex > 0 ? _previousQuestion : null,
                    child: const Text('Previous'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(16.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _selectedAnswer != null ? _nextQuestion : null,
                    child: Text(_questionIndex == _questions.length - 1
                        ? 'Finish Quiz'
                        : 'Next'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


// 3. Result Screen (Receives score data via arguments)

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Retrieve arguments passed from the QuizScreen
    final Map<String, int> args = ModalRoute.of(context)!.settings.arguments as Map<String, int>;
    final int score = args['score']!;
    final int totalQuestions = args['totalQuestions']!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Results'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false, // Hide back button on app bar
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Quiz Finished! 🎉',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              'Your Score: $score / $totalQuestions',
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.green),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () {
                // Navigate back to the WelcomeScreen and remove all other routes
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/', // Go back to the root route
                      (route) => false, // Remove all routes from the stack
                );
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Restart Quiz'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}