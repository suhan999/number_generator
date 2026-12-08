import 'package:material_ui/material_ui.dart';
import 'package:number_generator/models/dashboard_model.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final DashboardModel _model = DashboardModel();
  late ({int num1, int num2}) numbers;
  int correctScore = 0;
  int incorrectScore = 0;
  String resultMessage = 'Pick the larger number';

  bool get _isGameOver => correctScore + incorrectScore >= 10;

  @override
  void initState() {
    super.initState();
    numbers = _model.generateNumber();
  }

  void _handleAnswer(int selectedNumber) {
    if (_isGameOver) return;

    final isCorrect = _model.checkAnswer(
      selectedNumber: selectedNumber,
      num1: numbers.num1,
      num2: numbers.num2,
    );

    setState(() {
      if (isCorrect) {
        correctScore++;
      } else {
        incorrectScore++;
      }

      if (_isGameOver) {
        resultMessage = _model.didWin(correctScore) ? 'You win!' : 'You lose!';
      } else {
        resultMessage = isCorrect ? 'Correct!' : 'Wrong!';
        numbers = _model.generateNumber();
      }
    });
  }

  void _resetGame() {
    setState(() {
      correctScore = 0;
      incorrectScore = 0;
      resultMessage = 'Pick the larger number';
      numbers = _model.generateNumber();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber[50],
      appBar: AppBar(title: const Text('Number Generator'), centerTitle: true),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Choose the greater number',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 28),
                Row(
                  children: [
                    Expanded(
                      child: _numberButton(
                        key: const Key('number1'),
                        number: numbers.num1,
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _numberButton(
                        key: const Key('number2'),
                        number: numbers.num2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  'Result: $resultMessage',
                  key: const Key('result'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Correct: $correctScore',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Incorrect: $incorrectScore',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amberAccent,
                      foregroundColor: Colors.black87,
                    ),
                    onPressed: _resetGame,
                    child: const Text('Reset'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _numberButton({required Key key, required int number}) {
    return SizedBox(
      height: 80,
      child: ElevatedButton(
        key: key,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.amberAccent,
          foregroundColor: Colors.black87,
        ),
        onPressed: _isGameOver ? null : () => _handleAnswer(number),
        child: Text('$number', style: const TextStyle(fontSize: 30)),
      ),
    );
  }
}
