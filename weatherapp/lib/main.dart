import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import 'package:weatherapp/Login/Login_screen.dart';
import 'package:weatherapp/Login/Register_screen.dart';
import 'package:weatherapp/firebase_options.dart';
import 'package:weatherapp/home/home_screen.dart';
import 'package:weatherapp/Login/Controller/Login_Controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize your LoginController here so it's ready for Get.find()
  Get.put(LoginController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // Base size for your UI design (Figma)
      minTextAdapt: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'Weather App',
          theme: ThemeData(
            brightness: Brightness.dark,
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: const Color(0xFF1E1E1E),
            fontFamily: 'Roboto',
          ),
          debugShowCheckedModeBanner: false,
          home: const AuthWrapper(),
          getPages: [
            GetPage(name: '/login', page: () => const LoginScreen()),
            GetPage(name: '/register', page: () => const RegisterScreen()),
            GetPage(name: '/home', page: () => HomeScreen()),
            // Add more pages if needed
          ],
        );
      },
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData) {
          return HomeScreen();
        }

        return const LoginScreen();
      },
    );
  }
}
