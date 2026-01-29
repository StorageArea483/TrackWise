import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:trackwise_new/splash_screens/splash_screen.dart';
import 'styles/style.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('userExpenses');
  runApp(
    MaterialApp(
      theme: myTheme,
      debugShowCheckedModeBanner: false,
      title: 'TrackWise',
      home: SplashScreen(),
    ),
  );
}
