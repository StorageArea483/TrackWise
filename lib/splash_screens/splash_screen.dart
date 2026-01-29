import 'package:flutter/material.dart';
import 'package:trackwise_new/boarding_screens/boarding_screens.dart';
import 'package:trackwise_new/login/login_screen.dart';
import 'package:trackwise_new/page_transitions/page_transiton.dart';
import 'package:trackwise_new/styles/style.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../home_screens/home_screen.dart';
import 'hero_content.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    changeScreen();
  }

  Future<void> changeScreen() async {
    await Future.delayed(Duration(seconds: 5));
    if (!mounted) return;
    final prefs = await SharedPreferences.getInstance();
    final userName = prefs.getString('userName');
    final userAmount = prefs.getString('userAmount');
    if (mounted &&
        userName != null &&
        userName.isNotEmpty &&
        userAmount != null &&
        userAmount.isNotEmpty) {
      // ignore: use_build_context_synchronously
      pageTransition(context, HomeScreen());
    } else if (prefs.getBool('boardingPage') ?? false) {
      // ignore: use_build_context_synchronously
      pageTransition(context, LoginScreen());
    } else {
      // ignore: use_build_context_synchronously
      pageTransition(context, BoardingScreens());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFC1CC),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const HeroContent(),
            Text(
              'Loading please wait...',
              style: myTheme.textTheme.displayMedium,
            ),
          ],
        ),
      ),
    );
  }
}
