import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_style.dart';
import 'package:flutter/material.dart';

class AppTheme{
 static final ThemeData lightTheme = ThemeData(
   appBarTheme: AppBarTheme(
     shape: RoundedRectangleBorder(
         borderRadius: BorderRadiusGeometry.only(
           bottomLeft: Radius.circular(30),
           bottomRight:  Radius.circular(30),
         )
     ),
   ),
   floatingActionButtonTheme: FloatingActionButtonThemeData(
     backgroundColor: AppColors.primaryColor,
     shape: StadiumBorder(
         side: BorderSide(width: 4,color: AppColors.whiteColor)
     ),

   ),

   bottomNavigationBarTheme:BottomNavigationBarThemeData(
     backgroundColor: Colors.transparent,
     elevation: 0,
     type: BottomNavigationBarType.fixed,
     selectedItemColor:AppColors.whiteColor,
       unselectedItemColor: AppColors.whiteColor,
     selectedLabelStyle: AppStyle.bold12white,
     unselectedLabelStyle: AppStyle.bold12white,
     showUnselectedLabels: true,
   ) ,
     focusColor: AppColors.whiteColor,
 primaryColor: AppColors.primaryColor,
  scaffoldBackgroundColor: AppColors.whiteColor,
textTheme: TextTheme(
 headlineLarge: AppStyle.bold20Black,
  headlineMedium: AppStyle.medium16Primary,
  headlineSmall: AppStyle.medium16white,
)

 );
 static final ThemeData darkTheme = ThemeData(
     appBarTheme: AppBarTheme(
       shape: RoundedRectangleBorder(
           borderRadius: BorderRadiusGeometry.only(
             bottomLeft: Radius.circular(30),
             bottomRight:  Radius.circular(30),
           )
       ),

     ),
     floatingActionButtonTheme: FloatingActionButtonThemeData(
         backgroundColor: AppColors.darkBgColor,
         shape:StadiumBorder(
           side: BorderSide(width: 4,color: AppColors.whiteColor)
         )
     ),
     bottomNavigationBarTheme:BottomNavigationBarThemeData(
       elevation: 0,
         backgroundColor: Colors.transparent,
         type: BottomNavigationBarType.fixed,
         selectedItemColor:AppColors.whiteColor,
       unselectedItemColor: AppColors.whiteColor,
       selectedLabelStyle: AppStyle.bold12white,
       unselectedLabelStyle: AppStyle.bold12white,
       showUnselectedLabels: true,
     ) ,
     focusColor: AppColors.primaryColor,
     primaryColor: AppColors.darkBgColor,
     scaffoldBackgroundColor: AppColors.darkBgColor,
     textTheme: TextTheme(
         headlineLarge: AppStyle.bold20White,
       headlineMedium: AppStyle.medium16white,
       headlineSmall: AppStyle.medium16white,
     )

 );

}