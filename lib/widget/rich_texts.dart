import 'package:flutter/material.dart';

class RichTexts extends StatelessWidget {
  const RichTexts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RichText(
          text: TextSpan(
            text: 'Hello ',
            children: [
              TextSpan(
                text: 'World ',
              ),
              TextSpan(
                text: 'Welcome ',
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
              TextSpan(text: 'to our school'),
            ],
          ),
        ),
      ),
    );
  }
}
