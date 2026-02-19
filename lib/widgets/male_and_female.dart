import 'package:bmi_app/core/colors.dart';
import 'package:flutter/material.dart';

class MaleAndFemale extends StatelessWidget {
  const MaleAndFemale({
    super.key,
    required this.text,
    required this.icon,
     required this.color,
     required this.onTap,
  });
  final String text;
  final IconData icon;
  final Color color;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            Icon(icon,
              color: AppColors.whiteColor,
              size: 80,
            ),
            Text(text,
              style: TextStyle(
                color: AppColors.whiteColor,
                fontSize: 18,
              ),
            ),
            ],
          ),
        ),
      ),
    );
  }
}
