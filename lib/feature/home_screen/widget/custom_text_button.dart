import 'package:flutter/material.dart';

import '../../../core/color_manager.dart';
class CustomTextButton extends StatelessWidget {
  final String text;
  final bool isSelect;
  const CustomTextButton({
    super.key,
    required this.text,
    this.isSelect = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
        style: TextButton.styleFrom(
          backgroundColor: isSelect ? ColorManager.primaryColor : Colors.grey,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: () {

    }, child: Text(text,style: TextStyle(color: isSelect ? Colors.white : Colors.black,),));
  }
}