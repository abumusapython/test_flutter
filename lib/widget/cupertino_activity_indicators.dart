import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CupertinoActivityIndicators extends StatelessWidget {
  const CupertinoActivityIndicators({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Center(
        child: CupertinoActivityIndicator(
          radius: 50,
          color: Colors.red,
          // animating: false,
        ),
      )),
    );
  }
}
