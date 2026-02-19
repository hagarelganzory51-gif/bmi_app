import 'package:bmi_app/core/colors.dart';
import 'package:bmi_app/pages/result_screen.dart';
import 'package:bmi_app/widgets/age_card.dart';
import 'package:bmi_app/widgets/calculate_button.dart';
import 'package:bmi_app/widgets/height_widget.dart';
import 'package:bmi_app/widgets/male_and_female.dart';
import 'package:flutter/material.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});
  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
int age = 20 ;
int weight = 60 ;
int height = 180 ;
bool isMale = true ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: const Text('BMI Calculator',
            style: TextStyle(
              fontSize: 20,
              color:AppColors.whiteColor,
            )
        ),
      ),
      body: 
      Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          spacing: 10,
          children: [
        genderCard(),
        HeightWidget(
          height: height,
          onChanged: (value){
            setState(() {
              height = value.toInt();
            });
          },
        ),
          ageAndWeightWidget(),
        CalculateButton(
          onPressed: (){
            double result = weight / (height/100 * height/100) ;
            Navigator.of( context).push(MaterialPageRoute(
              builder: (context) => ResultScreen(result:result )));
          },
          height: 50,
          text: 'Calculate',
        ),
          ],
        ),
      ),
      
    );
  }

  Expanded genderCard() {

    return Expanded(child: Row(
         spacing: 10,
        children: [
          MaleAndFemale(
            color: isMale ? AppColors.primaryColor : AppColors.cardColor,
            icon: Icons.male,
            text: 'Male',
            onTap: (){
              setState(() {
                isMale = true ;
              });
            },
          ),
          MaleAndFemale(
            color: !isMale ? AppColors.primaryColor : AppColors.cardColor,
            icon: Icons.female,
            text: 'Female',
            onTap: (){
              setState(() {
                isMale = false ;
              });
            },
          ),
        ],
      ),
      );
  }
 Expanded ageAndWeightWidget() {
    return Expanded(child: Row(
         spacing: 10,
        children: [
          AgeCard(
            value: weight,
            text: 'Weight',
            onadd: (){
              setState(() {
                weight++;
              });
            },
            onremove: (){
              setState(() {
                weight--;
              });
            },
          
          ),
         AgeCard(
          
           text: 'Age',
            value: age,
            onadd: (){
              setState(() {
                age++;
              });
            },
            onremove: (){
              setState(() {
                age--;
              });
            },
         ),
        ],
      ),
      );
  }
}
