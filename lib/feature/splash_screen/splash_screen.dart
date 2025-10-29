import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/color_manager.dart';
import '../../core/firebase/firebase_db.dart';
import '../authentication/cubit/cubit_logic.dart';
import '../on_boarding/on_boarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return; // Check if the widget is still mounted before navigating

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => BlocProvider(
          create: (context) => AuthLogic(firebaseDataBase: FirebaseDataBase()),
          child: OnBoardingScreen(),
        ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/Group.png'),
            Text('Popular Recipes',style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),)
          ],
        ),
      ),
    );
  }
}
