import 'package:flutter/material.dart';

class StyledInputContainer extends StatelessWidget {
  final Color? color;
  final Widget child;
  final double width;
  const StyledInputContainer({
    super.key,
    required this.child,
    required this.width,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: width,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black45, blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      child: child,
    );
  }
}
