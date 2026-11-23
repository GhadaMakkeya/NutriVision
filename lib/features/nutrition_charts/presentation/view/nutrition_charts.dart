import 'package:flutter/material.dart';

class NutritionCharts extends StatelessWidget {
  const NutritionCharts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nutrition Charts'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Nutrition Charts Content'),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
            },
            child: Text('Go to Meal History'),
          ),
        ],
      ),
    );
  }
}