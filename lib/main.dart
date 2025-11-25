import 'package:flutter/material.dart';
import 'survey.dart';

void main() {
  runApp(HealthSurveyApp());
}

class HealthSurveyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Health Survey',
      debugShowCheckedModeBanner: false,

      home: SurveyPage(),
    );
  }
}
