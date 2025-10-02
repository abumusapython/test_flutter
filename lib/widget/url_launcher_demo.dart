import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherDemo extends StatelessWidget {
  const UrlLauncherDemo({super.key});

  Future<void> _launchURL(Uri url) async {
    if (await launchUrl(url)) {
      throw "Could not launch $url";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            final Uri uri = Uri.parse('https://pub.dev/');
            _launchURL(uri);
          },
          child: Text('Lounch URL'),
        ),
      ),
    );
  }
}
