import 'package:bmi_app/core/colors.dart';
import 'package:bmi_app/pages/bmi_screen.dart';
import 'package:bmi_app/widgets/calculate_button.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.result, });
  final double result;
 String getCatogry(){
    if(result<18){
      return 'Underwight';
    }else if(result<25){
      return 'normal';
    }else if(result<30){
      return 'overwight';
    }else{
      return 'obese';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,
              color: AppColors.whiteColor),
          onPressed: () {
            Navigator.of(context).pop(BmiScreen());
          },
        ),
        backgroundColor: AppColors.backgroundColor,
      ),
      body: 
         Padding(
           padding: const EdgeInsets.all(15),
           child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 20,
             children: [
               Text('Your Result ',
               textAlign: TextAlign.start,
               style: const TextStyle(
                 fontSize: 25,
                 color: AppColors.whiteColor,
               ),
               ),
               Expanded(
                 child: Container(
                   width: double.infinity,
                   color: AppColors.cardColor,
                   child:Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(getCatogry(),
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColors.primaryColor,
                        ),
                        ),
                        Text(result.toStringAsFixed(2),
                        style: TextStyle(
                          fontSize: 50,
                          color: AppColors.whiteColor,
                          fontWeight: FontWeight.bold
                        ),
                        ),
                        SizedBox(height: 10,),
                       
                        ],
                   ) ,
                 ),
               ),
               CalculateButton(
                 onPressed: (){
                  Navigator.of(context).pop(BmiScreen());
                 },
                  height: 100,
                  text: 'Re-Calculate',
               ),
             ],
           ),
         ), 
    );
  }
}