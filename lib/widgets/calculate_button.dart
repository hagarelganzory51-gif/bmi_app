import 'package:bmi_app/core/colors.dart';
import 'package:flutter/material.dart';

class CalculateButton extends StatelessWidget {
  const CalculateButton({
    super.key,
    required this.text,
    required this.height, required this.onPressed,
  });
  final String text;
  final double height ;
  final Function() onPressed ;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            ),
        ),
        onPressed: onPressed,
       child: Text(text,
        style: TextStyle(
          fontSize: 20,
          color:AppColors.whiteColor,
        )
       ),
       ),
    );
  }
}
