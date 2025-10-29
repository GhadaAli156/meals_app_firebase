import 'package:flutter/material.dart';

class CustomGrid extends StatelessWidget {
  final String text;
  final String image;
  const CustomGrid({
    super.key,
    required this.text,
    required this.image
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
      ),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        height: 138,
        width: 146,
        child: Column(
          children: [
            Stack(
              children: [
                Image.asset(
                  image,
                  fit: BoxFit.cover,
                  height: 138,
                  width: 146,
                ),
                const Positioned(
                  top: 8,
                  right: 8,
                  child: Icon(Icons.favorite_border, color: Colors.white),
                ),
              ],
            ),
            Text(text,style: TextStyle(height: 2,fontSize: 16),)
          ],
        )
      ),

    );
  }
}