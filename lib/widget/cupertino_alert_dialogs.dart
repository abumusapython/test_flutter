import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CupertinoAlertDialogs extends StatefulWidget {
  const CupertinoAlertDialogs({super.key});

  @override
  State<CupertinoAlertDialogs> createState() => _CupertinoAlertDialogsState();
}

class _CupertinoAlertDialogsState extends State<CupertinoAlertDialogs> {
  @override
  Widget build(BuildContext context) {
    final dialog = CupertinoAlertDialog(
      title: Text('Are you sure add to card'),
      content: Text('Select yes or no'),
      actions: [
        CupertinoButton(
          child: Text('Yes'),
          onPressed: () {
            setState(
              () {
                Navigator.pop(context);
              },
            );
          },
        ),
        CupertinoButton(
          child: Text('No'),
          onPressed: () {
            setState(
              () {
                Navigator.pop(context);
              },
            );
          },
        ),
      ],
    );
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: TextButton(
            onPressed: () {
              setState(
                () {
                  showCupertinoModalPopup(
                    context: context,
                    builder: (context) => dialog,
                  );
                },
              );
            },
            child: Text('Cupertino'),
          ),
        ),
      ),
    );
  }
}
