import 'package:flutter/material.dart';
import 'result.dart';

class SurveyPage extends StatefulWidget {
  @override
  State<SurveyPage> createState() => _SurveyPageState();
}

class _SurveyPageState extends State<SurveyPage> {
  // Options
  final List<String> foodOptions = ["Healthy", "Moderate", "Unhealthy"];
  final List<String> sleepOptions = ["<5 hours", "5-8 hours", ">8 hours"];
  final List<String> caffeineOptions = ["None", "1-2 cups", ">2 cups"];

  // Selected indexes
  int foodSelected = -1;
  int sleepSelected = -1;
  int caffeineSelected = -1;

  Widget buildQuestion(String questionText, List<String> options, int selectedIndex, Function(int) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(questionText, style: TextStyle(fontSize: 18)),
        SizedBox(height: 5),
        ...List.generate(options.length, (i) {
          return Row(
            children: [
              Checkbox(
                value: selectedIndex == i,
                activeColor:Colors.blue,
                onChanged: (value) {
                  onChanged(i);
                },
              ),
              Text(options[i], style: TextStyle(fontSize: 16)),
            ],
          );
        }),
        SizedBox(height: 20),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,

        leading: IconButton(

          icon: Icon(Icons.restart_alt, color: Colors.black),
          onPressed: () {
          },
        ),
        title: Text("Daily Health Survey", style: TextStyle(color: Colors.black)),
        centerTitle: true,

      ),
      body: ListView(

        children: [
          buildQuestion("1. What type of food did you eat today?", foodOptions, foodSelected,
                  (i) => setState(() => foodSelected = i)),
          buildQuestion("2. How many hours did you sleep?", sleepOptions, sleepSelected,
                  (i) => setState(() => sleepSelected = i)),
          buildQuestion("3. How much caffeine did you take?", caffeineOptions, caffeineSelected,
                  (i) => setState(() => caffeineSelected = i)),

          ElevatedButton(
            child: Text("Check Health"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ResultPage(
                    food: foodSelected,
                    sleep: sleepSelected,
                    caffeine: caffeineSelected,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
