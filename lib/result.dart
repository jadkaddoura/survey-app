import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final int food;
  final int sleep;
  final int caffeine;

  ResultPage({required this.food, required this.sleep, required this.caffeine});

  @override
  Widget build(BuildContext context) {
    int score = 0;
    if (food == 0)
      score += 2;
    if (food == 1)
      score += 1;
    if (sleep == 1 || sleep == 2)
      score += 2;
    if (sleep == 0)
      score += 0;
    if (caffeine == 0)
      score += 2;
    if (caffeine == 1)
      score += 1;

    String result = "";
    if (score >= 5)
      result = "You are healthy today! \n niceee  \n by  ' Jad '\n thanks ";
    else if (score >= 3)
      result = "You are moderately healthy today.\n get better soon \n  by Jad ️\n thanks";
    else
      result = "You are not healthy today.  \n pls be more careful  \n  by Jad\n thanks";

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Result", style: TextStyle(color: Colors.black)),
        centerTitle: true,
        leading: IconButton(

          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
        child: Text(
          result,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
