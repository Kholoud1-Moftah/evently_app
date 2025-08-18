import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_style.dart';
import 'package:flutter/material.dart';

typedef  OnValidator = String? Function(String?)?;
class CustomTextFormField extends StatelessWidget {
  Color colorBorderSide;
  String? hintText;
  String? labelText;
  TextStyle? labelStyle;
  TextStyle? hintStyle;
  Widget? prefixIcon ;
  Widget? suffixIcon;
  OnValidator validator;
  TextEditingController controller;
  TextInputType keyboardType;
  bool obscureText;
   CustomTextFormField({super.key,
     this.colorBorderSide = AppColors.grayColor,
     this.hintText,
     this.hintStyle,
     this.labelStyle,
     this.labelText,
     this.suffixIcon,
     this.prefixIcon,
     this.validator,
     required this.controller,
     this.keyboardType = TextInputType.text,
     this.obscureText = false,
   });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal:width*0.04 ),
      child: TextFormField(
        decoration: InputDecoration(
          enabledBorder: builtDecorationBorder(colorBorderSide: colorBorderSide),
          focusedBorder: builtDecorationBorder(colorBorderSide: colorBorderSide),
          errorBorder: builtDecorationBorder(colorBorderSide: AppColors.redColor),
          focusedErrorBorder: builtDecorationBorder(colorBorderSide: AppColors.redColor),
          errorStyle: AppStyle.medium16Primary.copyWith(color: AppColors.redColor),
          hintText: hintText,
          hintStyle: hintStyle ?? AppStyle.medium16Gray,
          labelText: labelText,
          labelStyle: labelStyle ?? AppStyle.medium16Gray,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
        ),
        validator:validator ,
        controller:controller ,
        keyboardType: keyboardType,
        obscureText: obscureText,
      ),
    );
  }
  OutlineInputBorder builtDecorationBorder({required colorBorderSide}){
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(
        color:colorBorderSide ,
        width: 1,
      ),
    );
  }
}
