import 'package:flutter/material.dart';
import 'dart:math'; // ⭐ เพิ่มสำหรับ ^ และ √

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "cw2", home: MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int num = 0;
  String num2 = "";
  String num1 = "";
  String showvalue = "0";
  String operator = "";
  double result = 0;

  String percentValue = ""; // ⭐ เพิ่มสำหรับ %

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculator")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(showvalue, style: TextStyle(fontSize: 40)),
            SizedBox(height: 10),

            /// ====== แถว 7 8 9 + ======
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "7";
                        showvalue = num1;
                      } else {
                        num2 += "7";
                        showvalue = num2;
                      }
                    });
                  },
                  child: Text("7", style: TextStyle(fontSize: 30)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "8";
                        showvalue = num1;
                      } else {
                        num2 += "8";
                        showvalue = num2;
                      }
                    });
                  },
                  child: Text("8", style: TextStyle(fontSize: 30)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "9";
                        showvalue = num1;
                      } else {
                        num2 += "9";
                        showvalue = num2;
                      }
                    });
                  },
                  child: Text("9", style: TextStyle(fontSize: 30)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      operator = "+";
                    });
                  },
                  child: Text("+", style: TextStyle(fontSize: 30)),
                )
              ],
            ),

            SizedBox(height: 10),

            /// ====== แถว 4 5 6 - ======
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "4";
                        showvalue = num1;
                      } else {
                        num2 += "4";
                        showvalue = num2;
                      }
                    });
                  },
                  child: Text("4", style: TextStyle(fontSize: 30)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "5";
                        showvalue = num1;
                      } else {
                        num2 += "5";
                        showvalue = num2;
                      }
                    });
                  },
                  child: Text("5", style: TextStyle(fontSize: 30)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "6";
                        showvalue = num1;
                      } else {
                        num2 += "6";
                        showvalue = num2;
                      }
                    });
                  },
                  child: Text("6", style: TextStyle(fontSize: 30)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      operator = "-";
                    });
                  },
                  child: Text("-", style: TextStyle(fontSize: 30)),
                )
              ],
            ),

            SizedBox(height: 10),

            /// ====== แถว 1 2 3 * ======
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "1";
                        showvalue = num1;
                      } else {
                        num2 += "1";
                        showvalue = num2;
                      }
                    });
                  },
                  child: Text("1", style: TextStyle(fontSize: 30)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "2";
                        showvalue = num1;
                      } else {
                        num2 += "2";
                        showvalue = num2;
                      }
                    });
                  },
                  child: Text("2", style: TextStyle(fontSize: 30)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "3";
                        showvalue = num1;
                      } else {
                        num2 += "3";
                        showvalue = num2;
                      }
                    });
                  },
                  child: Text("3", style: TextStyle(fontSize: 30)),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      operator = "*";
                    });
                  },
                  child: Text("*", style: TextStyle(fontSize: 30)),
                )
              ],
            ),

            SizedBox(height: 10),

            /// ====== แถว 0 C = / ======
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        num1 += "0";
                        showvalue = num1;
                      } else {
                        num2 += "0";
                        showvalue = num2;
                      }
                    });
                  },
                  child: Text("0", style: TextStyle(fontSize: 30)),
                ),
                SizedBox(width: 10),

                /// C
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      num1 = "";
                      num2 = "";
                      showvalue = "0";
                      operator = "";
                    });
                  },
                  child: Text("C", style: TextStyle(fontSize: 30)),
                ),
                SizedBox(width: 10),

                /// =
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator == "+") {
                        result =
                            double.parse(num1) + double.parse(num2);
                      } else if (operator == "-") {
                        result =
                            double.parse(num1) - double.parse(num2);
                      } else if (operator == "*") {
                        result =
                            double.parse(num1) * double.parse(num2);
                      } else if (operator == "/") {
                        result =
                            double.parse(num1) / double.parse(num2);
                      } else if (operator == "%") {
                        result = (double.parse(percentValue) / 100) *
                            double.parse(num2);
                      } else if (operator == "^") {
                        result = pow(double.parse(num1),
                                double.parse(num2))
                            .toDouble();
                      }

                      showvalue = result.toString();
                      num1 = showvalue;
                      num2 = "";
                      operator = "";
                    });
                  },
                  child: Text("=", style: TextStyle(fontSize: 30)),
                ),
                SizedBox(width: 10),

                /// /
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      operator = "/";
                    });
                  },
                  child: Text("/", style: TextStyle(fontSize: 30)),
                ),
              ],
            ),

            SizedBox(height: 10),

            /// ====== แถวใหม่ DEL % ^ √ ======
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /// DEL
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (operator.isEmpty) {
                        if (num1.isNotEmpty) {
                          num1 =
                              num1.substring(0, num1.length - 1);
                          showvalue =
                              num1.isEmpty ? "0" : num1;
                        }
                      } else {
                        if (num2.isNotEmpty) {
                          num2 =
                              num2.substring(0, num2.length - 1);
                          showvalue =
                              num2.isEmpty ? "0" : num2;
                        }
                      }
                    });
                  },
                  child: Text("DEL"),
                ),
                SizedBox(width: 10),

                /// %
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      percentValue = num1;
                      operator = "%";
                      num1 = "";
                      showvalue = "%";
                    });
                  },
                  child: Text("%"),
                ),
                SizedBox(width: 10),

                /// ^
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      operator = "^";
                    });
                  },
                  child: Text("^"),
                ),
                SizedBox(width: 10),

                /// √
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      if (num1.isNotEmpty) {
                        result =
                            sqrt(double.parse(num1));
                        showvalue = result.toString();
                        num1 = showvalue;
                      }
                    });
                  },
                  child: Text("√"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
