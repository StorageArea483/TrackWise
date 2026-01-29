import 'package:flutter/material.dart';
import '../login/login_information_ui.dart';

class LoginHeroSection extends StatelessWidget {
  const LoginHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(30.0),
      width: MediaQuery.of(context).size.width * 0.9,
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.0),
        color: Color(0xFFFFE5EC),
      ),
      child: LoginInformationUi(),
    );
  }
}
