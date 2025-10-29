import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class CustomTextField extends StatelessWidget {
  final String hintText;
  final IconData? preIcon;
  final IconData? postIcon;
  final TextEditingController controller;
  final String? Function(String?) validator;
  const CustomTextField({super.key, required this.hintText,required this.preIcon,this.postIcon,required this.controller,required this.validator});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
        validator: validator,
        decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              color: Colors.black,
            ),
            enabledBorder: buildOutlineInputBorder(),
            focusedBorder: buildOutlineInputBorder(),
          prefixIcon: Icon(preIcon,color: Colors.black,),
          suffixIcon: Icon(postIcon,color: Colors.black,)

        )
    );
  }

  OutlineInputBorder buildOutlineInputBorder() {
    return OutlineInputBorder(
        borderSide: BorderSide(
            color: Colors.black,
        ),
    );
  }
}
