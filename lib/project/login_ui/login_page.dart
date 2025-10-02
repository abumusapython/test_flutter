import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(255, 255, 255, 1.0),
      body: _buildUI(context),
    );
  }
}

Widget _buildUI(BuildContext context) {
  return Column(
    children: [
      _headerUI(context),
    ],
  );
}

Widget _headerUI(BuildContext context) {
  return Container(
    width: MediaQuery.of(context).size.width,
    height: MediaQuery.of(context).size.height * 0.25,
    color: Color.fromRGBO(230, 253, 253, 1.0),
    padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text(
            'Sign In',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 30,
            ),
          ),
        ),
        Image.asset(
          'assetes/images/login.png',
          width: MediaQuery.of(context).size.width * 0.60,
          fit: BoxFit.fill,
        ),
      ],
    ),
  );
}
