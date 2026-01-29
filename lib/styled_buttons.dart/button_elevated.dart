import 'package:flutter/material.dart';
import '../styles/style.dart';

class ButtonElevated extends StatelessWidget {
  final String? message;
  final IconData? icon;
  final void Function() onPressed;
  const ButtonElevated({
    super.key,
    this.message,
    this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.pink[100],
        padding: EdgeInsets.symmetric(vertical: 15),
        minimumSize: Size(200, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        elevation: 5,
      ),
      icon: Icon(icon, color: Colors.pink[100], size: myTheme.iconTheme.size),
      label: Text(
        message!,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      onPressed: onPressed,
    );
  }
}
