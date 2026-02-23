import 'package:flutter/material.dart';
void main(){
  runApp(myApp());
}

class myApp extends StatelessWidget {
  const myApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Calculator()
    );
  }
}

class Calculator extends StatefulWidget{
  const Calculator({super.key});
  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  final arg1 = TextEditingController();
  final arg2 = TextEditingController();
  final operator = TextEditingController();
  double result = 0;
  @override
  void dispose() {
    arg1.dispose();
    arg2.dispose();
    super.dispose();
  } 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: arg1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter Number 1",
              ),
            ),
            TextField(
              controller: arg2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter Number 2",
              ),
            ),
            TextField(
              controller: operator,
              decoration: InputDecoration(
                labelText: "Enter an Operator",
              ),
            ),
          const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  double num1 = double.parse(arg1.text);
                  double num2 = double.parse(arg2.text);
                  String op = operator.text;
                  switch (op) {
                    case '+':
                      result = num1 + num2;
                      break;
                    case '-':
                      result = num1 - num2;
                      break;
                    case '*':
                      result = num1 * num2;
                      break;
                    case '/':
                      if (num2 != 0) {
                        result = num1 / num2;
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("ZerDivision Error")),
                        );
                        return;
                      }
                      break;
                    default:
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Invalid!!")),
                      );
                      return;
                  }
                });
              },
              child: Text("Calculate"),
            ),
            const SizedBox(height: 20),
            Text("Result: $result"),
          ],
        ),
      ) ,
    );
  }
}
