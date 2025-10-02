import 'package:flutter/material.dart';
import 'package:test_flutter/widget/cupertino_action_sheets.dart';
import 'package:test_flutter/widget/cupertino_alert_dialogs.dart';
import 'package:test_flutter/widget/listViewBuilder.dart';

class PageViews extends StatelessWidget {
  const PageViews({super.key});

  @override
  Widget build(BuildContext context) {
    PageController pageController = PageController();
    List<Widget> _listWidget = <Widget>[
      CupertinoActionSheets(),
      CupertinoAlertDialogs(),
      Listviewbuilder(),
    ];
    return Scaffold(
      body: SafeArea(
        child: PageView(
          onPageChanged: (value) {
            print(value);
          },
          controller: pageController,
          children: _listWidget,
          scrollDirection: Axis.horizontal,
        ),
      ),
    );
  }
}
