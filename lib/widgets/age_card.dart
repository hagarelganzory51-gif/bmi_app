import 'package:bmi_app/core/colors.dart';
import 'package:flutter/material.dart';

class AgeCard extends StatelessWidget {
  const AgeCard({
    super.key, required this.text, required this.onadd, required this.onremove, required this.value, 
  });
  final String text ;
  final int value ;
  final Function() onadd ;
  final Function() onremove ;
  
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Text(text,
            style: TextStyle(
              color: AppColors.whiteColor,
              fontSize: 18,
            ),
          ),
          Text(value.toString(),
            style: TextStyle(
              color: AppColors.whiteColor,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.greyColor,
                    foregroundColor: AppColors.whiteColor,
                  ),
                onPressed: onremove, icon: Icon(Icons.remove)),
              SizedBox(width: 10,),
              IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.greyColor,
                    foregroundColor: AppColors.whiteColor,
                  ),
                onPressed: onadd, icon: Icon(Icons.add)),
            ],
          )
          ],
        ),
      ),
    );
  }
}
