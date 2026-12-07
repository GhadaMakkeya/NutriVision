import 'package:flutter/material.dart';

class MealHistoryScreen extends StatelessWidget {
  const MealHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Meal History'),
      ),
      body: Center(
        child: Text('Meal History Content'),
      ),
    );
  }
}