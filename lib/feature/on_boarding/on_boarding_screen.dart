import 'package:flutter/material.dart';
import '../../core/color_manager.dart';
import '../../core/widget/custom_button.dart';
import '../authentication/log_in/log_in_screen.dart';
class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/onboarding.png'),
            Text('Help your path to health goals with happiness',maxLines: 2,textAlign: TextAlign.center ,style: TextStyle(
              height: 2,
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Colors.white
            ),),
            CustomButton(onPressed: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LogInScreen(),));
            }, title: 'Star')
          ],
        ),
      ),
    );
  }
}
