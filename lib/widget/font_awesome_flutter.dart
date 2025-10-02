import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class FontAwesomeFlutter extends StatefulWidget {
  const FontAwesomeFlutter({super.key});

  @override
  State<FontAwesomeFlutter> createState() => _FontAwesomeFlutterState();
}

class _FontAwesomeFlutterState extends State<FontAwesomeFlutter> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              IconButton(
                onPressed: () {},
                icon: FaIcon(
                  FontAwesomeIcons.car,
                ),
              ),
              Icon(Icons.car_repair)
            ],
          ),
        ),
      ),
    );
  }
}
