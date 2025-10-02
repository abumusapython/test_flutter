import 'package:flutter/material.dart';
import 'package:test_flutter/widget/cupertino_action_sheets.dart';
import 'package:test_flutter/widget/cupertino_alert_dialogs.dart';
import 'package:test_flutter/widget/listViewBuilder.dart';

class TabBars extends StatefulWidget {
  const TabBars({super.key});

  @override
  State<TabBars> createState() => _TabBarsState();
}

class _TabBarsState extends State<TabBars> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
          title: Text('Tab Bar'),
          bottom: TabBar(
            unselectedLabelColor: Colors.white.withOpacity(.7),
            labelColor: Colors.white,
            indicatorColor: Colors.white,
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorWeight: 6,
            tabs: [
              Tab(
                text: 'Chat',
                icon: Icon(
                  Icons.chat,
                  color: Colors.white,
                ),
              ),
              Tab(
                text: 'Alarm',
                icon: Icon(
                  Icons.alarm,
                  color: Colors.white,
                ),
              ),
              Tab(
                text: 'Notification',
                icon: Icon(
                  Icons.notification_add,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            CupertinoActionSheets(),
            CupertinoAlertDialogs(),
            Listviewbuilder(),
          ],
        ),
      ),
    );
  }
}
