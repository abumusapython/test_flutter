import 'package:flutter/material.dart';

class FittedBoxs extends StatelessWidget {
  const FittedBoxs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 100,
          width: 200,
          color: Colors.green,
          child: FittedBox(
            child: Text(
              'Hello',
              style: TextStyle(
                fontSize: 400,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
