import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/ui/home/taps/language/language_bottom_sheet.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_style.dart';
import 'package:evently_app/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/app_theme_provider.dart';
import 'theme/theme_bottom_sheet.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Scaffold(
        appBar:  AppBar(
          toolbarHeight: height * 0.20,
          shape: RoundedRectangleBorder(borderRadius: 
          BorderRadius.only(bottomLeft:Radius.circular(45) )),
          backgroundColor: AppColors.primaryColor,
          title: Row(
            children: [
              Image.asset('assets/images/profile_route.png'),
              SizedBox(width: width * 0.04,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Kholoud Moftah',style:AppStyle.bold24white ,),
                  SizedBox(height: height * 0.01,),
                  Text('KholoudMoftah1@gmail.com',style:AppStyle.medium16white ,)
                ],
              )
            ],
          ),
        ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.04,
            vertical: height *0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppLocalizations.of(context)!.language,
              style:Theme.of(context).textTheme.headlineLarge ,),
            Container(
              margin: EdgeInsets.symmetric(vertical: height * 0.02),
              padding: EdgeInsets.symmetric(horizontal: width * 0.02,
                  vertical: height * 0.01),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primaryColor,
                width: 2),
              ),
              child: InkWell(
                onTap: () {
                  showLanguageBottomSheet(context);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(languageProvider.appLanguage == 'en'?
                      AppLocalizations.of(context)!.english:
                    AppLocalizations.of(context)!.arabic,
                    style: AppStyle.bold20Primary,),
                    Icon(Icons.arrow_drop_down_outlined,
                    size: 35,color:AppColors.primaryColor ,),
                  ],
                ),
              ),
            ),
            SizedBox(height: height * 0.02,),
            Text(AppLocalizations.of(context)!.theme,
              style:Theme.of(context).textTheme.headlineLarge ,),
            Container(
              margin: EdgeInsets.symmetric(vertical: height * 0.02),
              padding: EdgeInsets.symmetric(horizontal: width * 0.02,
                  vertical: height * 0.01),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primaryColor,
                    width: 2),
              ),
              child: InkWell(
                onTap: () {
                  showThemeBottomSheet(context);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(themeProvider.appTheme == ThemeMode.dark?
                    AppLocalizations.of(context)!.dark:
                    AppLocalizations.of(context)!.light,
                      style: AppStyle.bold20Primary,),
                    Icon(Icons.arrow_drop_down_outlined,
                      size: 35,color:AppColors.primaryColor ,),
                  ],
                ),
              ),
            ),
            Spacer(),
            ElevatedButton(onPressed: () {

            },
                child:Row(
                  children: [
                   Icon(Icons.logout,color: AppColors.whiteColor,size: 35,) ,
                    SizedBox(width:  width * 0.02,),
                    Text(AppLocalizations.of(context)!.logout,
                    style:AppStyle.regular20white ,),
                  ],
                ),
           style: ElevatedButton.styleFrom(padding: EdgeInsets.symmetric(
             vertical: height * 0.02,
             horizontal: width * 0.04
           ),
             backgroundColor: AppColors.redColor,
             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))
           ) ,
            )
          ],
        ),
      ),
    );
  }
  void showLanguageBottomSheet(BuildContext context){
    showModalBottomSheet(context: context,
        builder: (context) => LanguageBottomSheet(),);

  }
  void showThemeBottomSheet(BuildContext context){
    showModalBottomSheet(context: context,
      builder: (context) => ThemeBottomSheet(),);

  }
}
