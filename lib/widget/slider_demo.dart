import 'package:flutter/material.dart';

class SliderDemo extends StatefulWidget {
  const SliderDemo({super.key});

  @override
  State<SliderDemo> createState() => _SliderDemoState();
}

class _SliderDemoState extends State<SliderDemo> {
  @override
  Widget build(BuildContext context) {
    double _sliderValue = 0;

    return Scaffold(
      body: SafeArea(
          child: Center(
        child: Slider(
          label: _sliderValue.round().toString(),
          min: 0,
          max: 100,
          divisions: 100,
          value: _sliderValue,
          onChanged: (double value) {
            setState(() {
              _sliderValue = value;
            });
          },
        ),
      )),
    );
  }
}
