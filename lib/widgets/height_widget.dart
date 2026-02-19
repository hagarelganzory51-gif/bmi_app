import 'package:bmi_app/core/colors.dart';
import 'package:flutter/material.dart';

class HeightWidget extends StatelessWidget {
  const HeightWidget({
    super.key,
    required this.height, required this.onChanged,
  });
  final int height ;
  final Function(double) onChanged ;
  @override
  Widget build(BuildContext context) {
    return Expanded(child: Container(
      decoration: BoxDecoration(
        color: AppColors.cardColor,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Height', style: TextStyle(color: AppColors.whiteColor, fontSize: 18)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(height.toString(), style: TextStyle(color: AppColors.whiteColor, fontSize: 40, fontWeight: FontWeight.bold)),
              Text('cm', style: TextStyle(color: AppColors.whiteColor, fontSize: 18)),
            ],
          ),
              Slider(
                activeColor: AppColors.primaryColor,
                inactiveColor: AppColors.whiteColor,
                max:220, min: 120,
              value:height.toDouble() , onChanged:onChanged)
        ],
      ),
    ),
    );
  }
}
