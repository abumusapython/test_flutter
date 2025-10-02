import 'package:flutter/material.dart';

class StepperDemo extends StatefulWidget {
  const StepperDemo({super.key});

  @override
  State<StepperDemo> createState() => _StepperDemoState();
}

class _StepperDemoState extends State<StepperDemo> {
  List<Step> listOfStepper() => [
        Step(
          title: Text('Beginner Lavel'),
          content: Text('Your are a Beginner Lavel Programmer!'),
        ),
        Step(
          title: Text('Mid Lavel'),
          content: Text('Your are a Mid Lavel Programmer!'),
        ),
        Step(
          title: Text('Advance'),
          content: Text('Your are a Advance Lavel Programmer!'),
        ),
      ];

  int _currentSteep = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stepper(
          onStepTapped: (value) {
            setState(() {
              _currentSteep = value;
            });
          },
          currentStep: _currentSteep,
          type: StepperType.vertical,
          steps: listOfStepper(),
        ),
      ),
    );
  }
}
