import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const BMICalculator());
}

class BMICalculator extends StatelessWidget {
  const BMICalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const InputPage(),
    );
  }
}

// --- Reusable Card Widget ---
class ReusableCard extends StatelessWidget {
  final Widget child;
  final Color color;
  final VoidCallback? onTap;

  const ReusableCard({super.key, required this.child, required this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(12.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}

// --- Input Page ---
class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  _InputPageState createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  double? bmiResult;
  String bmiCategory = '';

  void calculateBMI() {
    double? height = double.tryParse(heightController.text);
    double? weight = double.tryParse(weightController.text);

    if (height != null && weight != null && height > 0) {
      double heightInMeters = height / 100;
      double bmi = weight / pow(heightInMeters, 2);
      String category = '';

      if (bmi < 18.5) {
        category = 'Underweight';
      } else if (bmi < 24.9) {
        category = 'Normal';
      } else if (bmi < 29.9) {
        category = 'Overweight';
      } else {
        category = 'Obese';
      }

      setState(() {
        bmiResult = bmi;
        bmiCategory = category;
      });
    } else {
      setState(() {
        bmiResult = null;
        bmiCategory = '';
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid height and weight')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI Calculator'),
        backgroundColor: Colors.teal[700],
      ),
      body: Column(
        children: [
          ReusableCard(
            color: Colors.teal[100]!,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Height (cm)', style: TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                TextField(
                  controller: heightController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter your height in cm',
                  ),
                ),
                const SizedBox(height: 16),
                const Text('Weight (kg)', style: TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                TextField(
                  controller: weightController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter your weight in kg',
                  ),
                ),
              ],
            ),
          ),
          ReusableCard(
            color: Colors.teal[300]!,
            child: GestureDetector(
              onTap: calculateBMI,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 16.0),
                child: Center(
                  child: Text(
                    'Calculate BMI',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
          if (bmiResult != null)
            ReusableCard(
              color: Colors.teal[100]!,
              child: Column(
                children: [
                  Text(
                    'Your BMI: ${bmiResult!.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Category: $bmiCategory',
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
