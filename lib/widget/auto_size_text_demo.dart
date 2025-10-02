import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class AutoSizeTextDemo extends StatelessWidget {
  const AutoSizeTextDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 200,
          width: 300,
          color: Colors.green,
          child: AutoSizeText(
              'Helo world! Helo woo world! Helo world! Helo world! abu musa is here '),
        ),
      ),
    );
  }
}
