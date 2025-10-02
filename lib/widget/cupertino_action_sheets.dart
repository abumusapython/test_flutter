import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CupertinoActionSheets extends StatefulWidget {
  const CupertinoActionSheets({super.key});

  @override
  State<CupertinoActionSheets> createState() => _CupertinoActionSheetsState();
}

class _CupertinoActionSheetsState extends State<CupertinoActionSheets> {
  @override
  Widget build(BuildContext context) {
    final action = CupertinoActionSheet(
      title: Text('Are you sure'),
      message: Text('Select the Items'),
      cancelButton: CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('Cancel')),
      actions: [
        CupertinoActionSheetAction(
          onPressed: () {},
          child: Text('Orange'),
        ),
        CupertinoActionSheetAction(
          onPressed: () {},
          child: Text('Mango'),
        ),
      ],
    );
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: TextButton(
            onPressed: () {
              setState(() {
                showCupertinoModalPopup(
                  context: context,
                  builder: (context) => action,
                );
              });
            },
            child: Text('Click me'),
          ),
        ),
      ),
    );
  }
}
