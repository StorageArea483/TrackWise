import 'package:flutter/material.dart';
import '../styles/style.dart';

class LoginLogic extends StatelessWidget {
  final String information;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType type;

  const LoginLogic({
    super.key,
    required this.information,
    required this.controller,
    this.validator,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: myTheme.textTheme.bodySmall,
      decoration: InputDecoration(
        hintText: information,
        hintStyle: myTheme.textTheme.bodySmall,
        border: InputBorder.none,
        contentPadding: EdgeInsets.zero,
      ),
      validator: validator,
      keyboardType: type,
    );
  }
}
