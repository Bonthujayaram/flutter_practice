import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true, // Recommended for modern look
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
          ),
          filled: true,
          fillColor: Colors.white70,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
        ),
      ),
      home: const MyHomePage(title: 'Simple Calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  String? _operation;
  String _result = ''; // To store and display the calculation result or errors
  bool _termsAccepted = false; // State variable for the checkbox

  void _calculate() {
    final double? num1 = double.tryParse(_controller1.text);
    final double? num2 = double.tryParse(_controller2.text);

    if (num1 == null || num2 == null) {
      setState(() {
        _result = 'Error: Invalid input. Please enter valid numbers.';
      });
      return;
    }

    if (_operation == null) {
      setState(() {
        _result = 'Error: Please select an operation.';
      });
      return;
    }

    double calculationResult = 0;
    switch (_operation) {
      case 'add':
        calculationResult = num1 + num2;
        break;
      case 'subtract':
        calculationResult = num1 - num2;
        break;
      case 'multiply':
        calculationResult = num1 * num2;
        break;
      case 'divide':
        if (num2 == 0) {
          setState(() {
            _result = 'Error: Cannot divide by zero.';
          });
          return;
        }
        calculationResult = num1 / num2;
        break;
      default:
        setState(() {
          _result = 'Error: Unknown operation.';
        });
        return;
    }

    setState(() {
      if (calculationResult == calculationResult.truncateToDouble()) {
        _result = 'Result: ${calculationResult.toInt()}';
      } else {
        _result = 'Result: ${calculationResult.toStringAsFixed(2)}';
      }
    });
  }

  Widget _buildNumberTextField(
      TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
      ),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
      ],
    );
  }

  Widget _buildOperationRadio(String value, String title, IconData icon) {
    return InkWell(
      onTap: () {
        setState(() {
          _operation = value;
        });
      },
      borderRadius: BorderRadius.circular(8.0),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Radio<String>(
              value: value,
              groupValue: _operation,
              activeColor: Theme.of(context).colorScheme.primary,
              onChanged: (newValue) {
                setState(() {
                  _operation = newValue;
                });
              },
            ),
            Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 4),
            Text(title),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0), // Padding around the entire content
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column( // Directly contains the content, no Card
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  'Calculator',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 25),

                _buildNumberTextField(_controller1, 'Enter first number'),
                const SizedBox(height: 16),
                _buildNumberTextField(_controller2, 'Enter second number'),
                const SizedBox(height: 24),

                Text(
                  'Select Operation:',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  alignment: WrapAlignment.spaceAround,
                  spacing: 0,
                  runSpacing: 0,
                  children: [
                    _buildOperationRadio('add', 'Add', Icons.add),
                    _buildOperationRadio('subtract', 'Subtract', Icons.remove),
                    _buildOperationRadio('multiply', 'Multiply', Icons.close),
                    _buildOperationRadio('divide', 'Divide', Icons.percent_outlined),
                  ],
                ),
                const SizedBox(height: 24),

                ElevatedButton.icon(
                  icon: const Icon(Icons.calculate_outlined),
                  // Button is only active if _termsAccepted is true
                  onPressed: _termsAccepted ? _calculate : null,
                  label: const Text('Compute Result'),
                ),
                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: _termsAccepted,
                      onChanged: (bool? newValue) {
                        setState(() {
                          _termsAccepted = newValue ?? false;
                        });
                      },
                    ),
                    const Text('Terms and conditions accepted'),
                  ],
                ),
                const SizedBox(height: 24),

                if (_result.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                        color: _result.startsWith('Error:')
                            ? Colors.red.withOpacity(0.1)
                            : Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(8.0),
                        border: Border.all(
                          color: _result.startsWith('Error:')
                              ? Colors.redAccent
                              : Theme.of(context).colorScheme.primary,
                          width: 1.5,
                        )
                    ),
                    child: Text(
                      _result,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: _result.startsWith('Error:')
                            ? Colors.red[700]
                            : Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                const SizedBox(height: 30),

                Center(
                  child: Image.asset(
                    'assets/images/PASSPORT.png', // Ensure this path is correct
                    width: 120,
                    height: 120,
                    fit: BoxFit.contain,
                    errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
                      return Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(8.0),
                            border: Border.all(color: Colors.grey[400]!)
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.broken_image_outlined, color: Colors.grey, size: 40),
                            SizedBox(height: 4),
                            Text(
                              'Image not found',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey, fontSize: 12),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
