import 'package:animation_and_image_picker/screens/homescreen.dart';
import 'package:flutter/material.dart';


void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;

  void toggleTheme() {
    setState(() {
      isDark = !isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Theme & Image Picker',
      theme: isDark ? ThemeData.dark() : ThemeData.light(),
      home: HomeScreen(
        isDark: isDark,
        toggleTheme: toggleTheme,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
