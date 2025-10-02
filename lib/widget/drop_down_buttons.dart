import 'package:flutter/material.dart';

class DropDownButtons extends StatefulWidget {
  const DropDownButtons({super.key});

  @override
  State<DropDownButtons> createState() => _DropDownButtonsState();
}

class _DropDownButtonsState extends State<DropDownButtons> {
  String? dropdwonValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50),
        child: SafeArea(
          child: Center(
            child: DropdownButton(
              value: dropdwonValue,
              isExpanded: true,
              dropdownColor: Colors.green,
              hint: Text(
                'Select your city',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              icon: Icon(Icons.keyboard_arrow_down),
              onChanged: (value) {
                setState(() {
                  dropdwonValue = value;
                });
              },
              items: [
                DropdownMenuItem(
                  child: Text('Dhaka'),
                  value: 'dhaka',
                ),
                DropdownMenuItem(
                  child: Text('Khulna'),
                  value: 'khulna',
                ),
                DropdownMenuItem(
                  child: Text('Narail'),
                  value: 'narail',
                ),
                DropdownMenuItem(
                  child: Text('Gopalganj'),
                  value: 'gopalganj',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
