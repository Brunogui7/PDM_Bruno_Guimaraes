import 'package:flutter/material.dart';
import 'widgets/numeric_button.dart';
import 'widgets/operation_button.dart';
import 'widgets/special_button.dart';
import 'widgets/display.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Simples',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({Key? key}) : super(key: key);

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String displayText = '';
  String resultText = '0';
  String operationDisplay = '';
  String currentOperation = '';
  double firstValue = 0;
  bool shouldResetDisplay = false;

  void _onNumberPressed(String number) {
    setState(() {
      if (shouldResetDisplay) {
        displayText = number;
        shouldResetDisplay = false;
      } else {
        displayText += number;
      }
      resultText = displayText;
    });
  }

  void _onDecimalPressed() {
    setState(() {
      if (shouldResetDisplay) {
        displayText = '0.';
        shouldResetDisplay = false;
      } else if (!displayText.contains('.')) {
        displayText += '.';
      }
      resultText = displayText;
    });
  }

  void _onOperationPressed(String operation) {
    if (displayText.isEmpty) return;

    setState(() {
      firstValue = double.tryParse(displayText) ?? 0;
      currentOperation = operation;
      operationDisplay = '$displayText $operation';
      displayText = '';
      shouldResetDisplay = false;
    });
  }

  void _onEquals() {
    if (displayText.isEmpty || currentOperation.isEmpty) return;

    try {
      double secondValue = double.tryParse(displayText) ?? 0;
      double result = 0;

      switch (currentOperation) {
        case '+':
          result = firstValue + secondValue;
          break;
        case '-':
          result = firstValue - secondValue;
          break;
        case '×':
          result = firstValue * secondValue;
          break;
        case '÷':
          if (secondValue != 0) {
            result = firstValue / secondValue;
          } else {
            setState(() {
              resultText = 'Erro: Divisão por 0';
              displayText = '';
              operationDisplay = '';
              currentOperation = '';
              shouldResetDisplay = true;
            });
            return;
          }
          break;
      }

      setState(() {
        resultText = result % 1 == 0 ? result.toInt().toString() : result.toStringAsFixed(4);
        displayText = resultText;
        operationDisplay = '';
        currentOperation = '';
        shouldResetDisplay = true;
      });
    } catch (e) {
      setState(() {
        resultText = 'Erro';
        displayText = '';
        operationDisplay = '';
      });
    }
  }

  void _onClear() {
    setState(() {
      displayText = '';
      resultText = '0';
      operationDisplay = '';
      currentOperation = '';
      firstValue = 0;
      shouldResetDisplay = false;
    });
  }

  void _onBackspace() {
    setState(() {
      if (displayText.isNotEmpty) {
        displayText = displayText.substring(0, displayText.length - 1);
        resultText = displayText.isEmpty ? '0' : displayText;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text('Calculadora Simples'),
        centerTitle: true,
        backgroundColor: Colors.grey[850],
      ),
      body: Column(
        children: [
          // Display
          Display(
            displayText: operationDisplay.isEmpty 
              ? displayText 
              : '$operationDisplay ${displayText.isEmpty ? '' : displayText}',
            resultText: resultText,
          ),
          // Botões
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  // Linha 1: AC, DEL, /
                  Row(
                    children: [
                      SpecialButton(
                        label: 'AC',
                        type: SpecialButtonType.clear,
                        onPressed: _onClear,
                      ),
                      SpecialButton(
                        label: '⌫',
                        type: SpecialButtonType.delete,
                        onPressed: _onBackspace,
                      ),
                      OperationButton(
                        operation: '÷',
                        onPressed: () => _onOperationPressed('÷'),
                      ),
                    ],
                  ),
                  // Linha 2: 7, 8, 9, ×
                  Row(
                    children: [
                      NumericButton(label: '7', onPressed: () => _onNumberPressed('7')),
                      NumericButton(label: '8', onPressed: () => _onNumberPressed('8')),
                      NumericButton(label: '9', onPressed: () => _onNumberPressed('9')),
                      OperationButton(
                        operation: '×',
                        onPressed: () => _onOperationPressed('×'),
                      ),
                    ],
                  ),
                  // Linha 3: 4, 5, 6, -
                  Row(
                    children: [
                      NumericButton(label: '4', onPressed: () => _onNumberPressed('4')),
                      NumericButton(label: '5', onPressed: () => _onNumberPressed('5')),
                      NumericButton(label: '6', onPressed: () => _onNumberPressed('6')),
                      OperationButton(
                        operation: '-',
                        onPressed: () => _onOperationPressed('-'),
                      ),
                    ],
                  ),
                  // Linha 4: 1, 2, 3, +
                  Row(
                    children: [
                      NumericButton(label: '1', onPressed: () => _onNumberPressed('1')),
                      NumericButton(label: '2', onPressed: () => _onNumberPressed('2')),
                      NumericButton(label: '3', onPressed: () => _onNumberPressed('3')),
                      OperationButton(
                        operation: '+',
                        onPressed: () => _onOperationPressed('+'),
                      ),
                    ],
                  ),
                  // Linha 5: 0, ., =
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: NumericButton(
                          label: '0',
                          onPressed: () => _onNumberPressed('0'),
                        ),
                      ),
                      NumericButton(
                        label: '.',
                        onPressed: _onDecimalPressed,
                      ),
                      SpecialButton(
                        label: '=',
                        type: SpecialButtonType.equals,
                        onPressed: _onEquals,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
