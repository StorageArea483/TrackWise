import 'package:flutter/material.dart';
import 'package:trackwise_new/about_section/privacy_policy.dart';
import 'package:trackwise_new/home_screens/home_screen.dart';
import 'package:trackwise_new/page_transitions/page_transiton.dart';
import 'package:trackwise_new/splash_screens/text_rich.dart';

class About extends StatefulWidget {
  const About({super.key});

  @override
  State<About> createState() => _AboutState();
}

class _AboutState extends State<About> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFC1CC),
      appBar: AppBar(
        title: TextRich(firstWord: 'Track', lastWord: 'Wise'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            if (mounted) {
              pageTransition(context, HomeScreen());
            } else {
              return;
            }
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.6,
              height: 170,
              child: Image.asset('assets/logos/logo.webp'),
            ),
            SizedBox(height: 10.0),
            Text('Version 2.0.1'),
            SizedBox(height: 10.0),
            TextButton.icon(
              onPressed: () {
                if (mounted) {
                  pageTransition(context, PrivacyPolicy());
                } else {
                  return;
                }
              },
              label: Text(
                'Privacy Policy',
                style: TextStyle(
                  fontSize: 16.0,
                  decoration: TextDecoration.underline,
                  decorationThickness: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
