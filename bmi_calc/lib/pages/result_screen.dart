import 'package:bmi_calc/utils/colors.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.result});
  final double result;

  String getCategory() {
    if (result < 18.5) {
      return 'Underweight';
    } else if (result < 25) {
      return 'Normal';
    } else if (result < 30) {
      return 'Overweight';
    } else {
      return 'Obese';
    }
  }

  String getAdvice() {
    if (result < 18.5) {
      return 'You are underweight. Consider a balanced diet.';
    } else if (result < 25) {
      return 'your body weight is absolutely normal. Good Job!';
    } else if (result < 30) {
      return 'You are overweight. Regular exercise is recommended.';
    } else {
      return 'You are obese. Consult a healthcare provider for advice.';
    }
  }

  Color getColor() {
    if (result < 18.5) {
      return Colors.blue;
    } else if (result < 25) {
      return Colors.green;
    } else if (result < 30) {
      return Colors.red;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: yourresult(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            children: [
              resultText(),
              SizedBox(height: 50),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.cardColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      bmiStatus(),
                      SizedBox(height: 100),
                      bmiNum(),
                      SizedBox(height: 100),
                      bmiAdvice(),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),
              recalculateBtn(context),
            ],
          ),
        ),
      ),
    );
  }

  Row resultText() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'Your Result',
          style: TextStyle(fontSize: 36, color: AppColors.whiteColor),
        ),
      ],
    );
  }

  Row bmiAdvice() {
    return Row(
      children: [
        Expanded(
          child: Text(
            getAdvice(),
            style: TextStyle(fontSize: 16, color: AppColors.whiteColor),
            textAlign: TextAlign.center,
            softWrap: true,
          ),
        ),
      ],
    );
  }

  Row bmiStatus() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(getCategory(), style: TextStyle(fontSize: 25, color: getColor())),
      ],
    );
  }

  Row bmiNum() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          result.toStringAsFixed(2),
          style: TextStyle(fontSize: 60, color: AppColors.whiteColor),
        ),
      ],
    );
  }

  AppBar yourresult() {
    return AppBar(
      foregroundColor: AppColors.whiteColor,
      backgroundColor: AppColors.backgroundColor,
    );
  }

  SizedBox recalculateBtn(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 80,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        ),
        onPressed: () {
          Navigator.pop(context);
        },
        child: Text(
          'ReCalculate',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: AppColors.whiteColor,
          ),
        ),
      ),
    );
  }
}
