import 'package:bt_widget/screens/screen_2.dart';
import 'package:flutter/material.dart';
import 'screens/screen_1.dart';

void main() => runApp(const MaterialApp(home: MyApp()));

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Screen02();
  }
}
