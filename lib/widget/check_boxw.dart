import 'package:flutter/material.dart';

class CheckBoxw extends StatefulWidget {
  const CheckBoxw({super.key});

  @override
  State<CheckBoxw> createState() => _CheckBoxwState();
}

class _CheckBoxwState extends State<CheckBoxw> {
  @override
  Widget build(BuildContext context) {
    var isCheck = false;
    return Scaffold(
      body: Center(
        child: Checkbox(
          value: isCheck,
          onChanged: (bool? value) {
            setState(() {
              isCheck = value!;
              print(isCheck);
            });
          },
        ),
      ),
    );
  }
}
