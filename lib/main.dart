
import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {

  double size = 0;

  String display = "50";
  String firstNumber = "";
  String operator = "";
  bool newNumber = false;

  void buttonClick(String value) {

    setState(() {

      if (value == "Clear" || value == "clear") {
        display = "0";
        firstNumber = "";
        operator = "";
        newNumber = false;
      }

      else if ("0123456789.".contains(value) &&
          value.length == 1) {

        if (newNumber) {
          if (value == ".") {
            display = "0.";
          } else {
            display = value;
          }

          newNumber = false;
        }

        else if (value == "." && display.contains(".")) {
          return;
        }

        else if (display == "0" && value != ".") {
          display = value;
        }

        else {
          display = display + value;
        }
      }

      else if (value == "+" ||
          value == "-" ||
          value == "*" ||
          value == "/") {

        firstNumber = display;
        operator = value;
        newNumber = true;
      }


      else if (value == "=") {

        if (firstNumber.isEmpty || operator.isEmpty) {
          return;
        }

        double a = double.parse(firstNumber);
        double b = double.parse(display);
        double result = 0;

        if (operator == "+") {
          result = a + b;
        }

        else if (operator == "-") {
          result = a - b;
        }

        else if (operator == "*") {
          result = a * b;
        }

        else if (operator == "/") {

          if (b == 0) {
            display = "Cannot divide by zero";
            firstNumber = "";
            operator = "";
            newNumber = true;
            return;
          }

          result = a / b;
        }

        display = result.toString();

        if (display.endsWith(".0")) {
          display = display.substring(
              0, display.length - 2);
        }

        firstNumber = "";
        operator = "";
        newNumber = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    size = MediaQuery.of(context).size.width / 5;

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        backgroundColor: Colors.black,

        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [

                Container(
                  alignment: Alignment.bottomRight,
                  height: 220,
                  padding: EdgeInsets.all(10),

                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      display,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 100,
                      ),
                    ),
                  ),
                ),

                Row(
                  children: [
                    calcButton("7", const Color.fromARGB(255, 138, 103, 89)),
                    calcButton("8", const Color.fromARGB(255, 153, 109, 93)),
                    calcButton("9", const Color.fromARGB(255, 138, 103, 89)),
                    calcButton("*", const Color.fromARGB(255, 220, 199, 191)),
                  ],
                ),

  
                Row(
                  children: [
                    calcButton("6", const Color.fromARGB(255, 138, 103, 89)),
                    calcButton("5", const Color.fromARGB(255, 153, 109, 93)),
                    calcButton("4", const Color.fromARGB(255, 138, 103, 89)),
                    calcButton("/", const Color.fromARGB(255, 220, 199, 191)),
                  ],
                ),

   
                Row(
                  children: [
                    calcButton("3", const Color.fromARGB(255, 138, 103, 89)),
                    calcButton("2", const Color.fromARGB(255, 153, 109, 93)),
                    calcButton("1", const Color.fromARGB(255, 138, 103, 89)),
                    calcButton("-", const Color.fromARGB(255, 220, 199, 191)),
                  ],
                ),


                Row(
                  children: [
                    calcButton(".", const Color.fromARGB(255, 138, 103, 89)),
                    calcButton("0", const Color.fromARGB(255, 153, 109, 93)),
                    calcButton("=", const Color.fromARGB(255, 138, 103, 89)),
                    calcButton("+", const Color.fromARGB(255, 220, 199, 191)),
                  ],
                ),

                calcButton("Clear", Colors.black),

              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget calcButton(String text, Color bgColor) {

    return GestureDetector(
      onTap: () {
        buttonClick(text);
      },

      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(100),
        ),

        margin: EdgeInsets.all(10),
        height: size,
        width: size,
        alignment: Alignment.center,

        child: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
          ),
        ),
      ),
    );
  }
}
