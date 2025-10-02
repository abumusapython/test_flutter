import 'package:flutter/material.dart';

class ModalBottomSheetDemo extends StatelessWidget {
  const ModalBottomSheetDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: TextButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) {
                  return Column(
                    children: [
                      ListTile(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        title: Text('Share'),
                        leading: Icon(Icons.share),
                      ),
                      ListTile(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        title: Text('Copy'),
                        leading: Icon(Icons.copy),
                      ),
                      ListTile(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        title: Text('Edit'),
                        leading: Icon(Icons.edit),
                      ),
                    ],
                  );
                },
              );
            },
            child: Text('Modal Bottom Sheet'),
          ),
        ),
      ),
    );
  }
}
