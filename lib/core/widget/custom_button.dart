import 'package:flutter/material.dart';

import '../color_manager.dart';
class CustomButton extends StatelessWidget {
  final Function() onPressed;
  final String title;
  const CustomButton({super.key,required this.onPressed, required this.title});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: ColorManager.buttonColor,
        minimumSize: Size(double.infinity, 70)
      ),
        onPressed: onPressed, child: Text(title,style: TextStyle(color: Colors.white,fontSize: 16),));
  }
}
