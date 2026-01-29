import 'package:flutter/material.dart';
import '../splash_screens/text_rich.dart';

class HeroContent extends StatelessWidget {
  const HeroContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.6,
          height: 120,
          child: Image.asset('assets/images/kitten_home.webp'),
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.6,
          height: 170,
          child: Image.asset('assets/logos/logo.webp'),
        ),
        TextRich(firstWord: 'Track', lastWord: 'Wise'),
      ],
    );
  }
}
