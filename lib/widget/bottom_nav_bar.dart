import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:bottom_navy_bar/bottom_navy_bar.dart';
import 'package:flutter/material.dart';

class DeviceInfoPlus extends StatefulWidget {
  const DeviceInfoPlus({super.key});

  @override
  State<DeviceInfoPlus> createState() => _DeviceInfoPlusState();
}

class _DeviceInfoPlusState extends State<DeviceInfoPlus> {
  @override
  Widget build(BuildContext context) {
    int _selectedBar = 0;
    return Scaffold(
      appBar: AppBar(
        title: Text('Device Info Plus'),
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 30,
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(
                height: 30,
              ),
              AnimatedTextKit(
                animatedTexts: [
                  TypewriterAnimatedText(
                    'This is text style animations',
                    textStyle: TextStyle(
                      fontSize: 20,
                    ),
                    speed: Duration(milliseconds: 200),
                  ),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              Text(
                'Your device ',
                style: TextStyle(
                  fontSize: 30,
                ),
              ),
              SizedBox(
                height: 30,
              ),
              Text(
                'Your device ',
                style: TextStyle(
                  fontSize: 30,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavyBar(
        selectedIndex: _selectedBar,
        items: [
          BottomNavyBarItem(
            icon: Icon(Icons.home),
            title: Text('Home'),
          ),
          BottomNavyBarItem(
            icon: Icon(Icons.settings),
            title: Text('Settings'),
          ),
          BottomNavyBarItem(
            icon: Icon(Icons.notifications),
            title: Text('Notifications'),
          ),
        ],
        onItemSelected: (value) {
          setState(() {
            _selectedBar = value;
          });
        },
      ),
    );
  }
}
