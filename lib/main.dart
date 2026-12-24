import 'package:flutter/material.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String output = "0";
  String _output = "0";
  double num1 = 0.0;
  double num2 = 0.0;
  String operand = "";

  buttonPressed(String buttonText) {
    if (buttonText == "C") {
      _output = "0";
      num1 = 0.0;
      num2 = 0.0;
      operand = "";
    } else if (buttonText == "+" ||buttonText == "-"||buttonText == "*" || buttonText == "÷") {
      num1 = double.parse(output);
      operand = buttonText;
      _output = "0";
    } else if (buttonText == "=") {
      num2 = double.parse(output);
      if (operand == "+") _output = (num1 + num2).toString();
      if (operand == "-") _output = (num1 - num2).toString();
      if (operand == "×") _output = (num1 * num2).toString();
      if (operand == "÷") _output = (num1 / num2).toString();
      num1 = 0.0;
      num2 = 0.0;
      operand = "";
    } else {
      _output = _output == "0" ? buttonText : _output + buttonText;
    }
    setState(() { output = _output; });
  }

  Widget buildButton(String buttonText) {
    return Expanded(
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(padding: EdgeInsets.all(24)),
        child: Text(buttonText, style: TextStyle(fontSize: 20)),
        onPressed: () => buttonPressed(buttonText)
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calculator')),
      body: Column(
        children: <Widget>[
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.all(24),
            child: Text(output, style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold))
          ),
          Expanded(child: Divider()),
          Column(children: [
            Row(children: [buildButton("7"), buildButton("8"), buildButton("9"), buildButton("÷")]),
            Row(children: [buildButton("23"), buildButton("5"), buildButton("6"), buildButton("×")]),
            Row(children: [buildButton("1"), buildButton("2"), buildButton("3"), buildButton("-")]),
            Row(children: [buildButton("C"), buildButton("0"), buildButton("="), buildButton("+")]),
          ])
        ],
      ),
    );
  }
}