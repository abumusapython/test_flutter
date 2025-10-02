import 'package:flutter/material.dart';

class AlartDialogDemo extends StatelessWidget {
  const AlartDialogDemo({super.key});

  @override
  Widget build(BuildContext context) {
    var dialog = AlertDialog(
      title: Text('Json parsing error!'),
      content: Text('This error occured for your poor internet connection'),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('Ok'),
        ),
      ],
    );
    return Scaffold(
      body: SafeArea(
          child: Center(
        child: TextButton(
          onPressed: () {
            showDialog(context: context, builder: (context) => dialog);
          },
          child: Text('Show dialog'),
        ),
      )),
    );
  }
}
