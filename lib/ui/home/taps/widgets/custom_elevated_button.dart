import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_style.dart';
import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  VoidCallback onPressed;
  String text;
  Color backgroundColor;
  TextStyle? textStyle;
  Color? colorSide;
  bool icon;
  Widget? iconWidget;
   CustomElevatedButton({super.key,required this.text,this.backgroundColor= AppColors.primaryColor,
   required this.onPressed, this.textStyle,this.colorSide,this.icon =false,this.iconWidget
   });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width  = MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: width*0.04 ),
      child: ElevatedButton(
        style:ElevatedButton.styleFrom(
          side: BorderSide(
            color: colorSide ?? AppColors.primaryColor,
          ),
          elevation: 0,
          padding: EdgeInsets.symmetric(vertical: height*0.02),
            backgroundColor:backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        )) ,
          onPressed: onPressed,
          child: icon ?
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                 iconWidget!,
                  SizedBox(width: width*0.02,),
                  Text(text,
                    style: textStyle ?? AppStyle.medium20white,),
                ],
              ):
          Text(text,
          style: textStyle ?? AppStyle.medium20white,),

      ),
    );
  }
}
