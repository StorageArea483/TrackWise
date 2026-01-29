import 'package:flutter/material.dart';
import '../styles/style.dart';
import '../login/login_hero_section.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFC1CC),
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.6,
                      height: 120,
                      child: Image.asset('assets/images/kitten_login.webp'),
                    ),
                    SizedBox(height: 30.0),
                    Text(
                      'Track your expenses',
                      style: myTheme.textTheme.displayMedium,
                    ),
                  ],
                ),
                const LoginHeroSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
