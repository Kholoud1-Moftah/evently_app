import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/providers/app_theme_provider.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeBottomSheet extends StatefulWidget {
  const ThemeBottomSheet({super.key});

  @override
  State<ThemeBottomSheet> createState() => _ThemeBottomSheetState();
}

class _ThemeBottomSheetState extends State<ThemeBottomSheet> {
  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppThemeProvider>(context);
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Padding(
      padding: const EdgeInsets.all(17),
      child: Column(
        crossAxisAlignment:CrossAxisAlignment.start  ,
        children: [
          InkWell(
            onTap: () {
             themeProvider.changeTheme(ThemeMode.dark);
            },
            child: themeProvider.appTheme == ThemeMode.dark ?
                getSelectedThemeItems(
                    textTheme: AppLocalizations.of(context)!.dark):
                getUnSelectedThemeItems(
                    textTheme:AppLocalizations.of(context)!.dark )
          ),
          SizedBox(height: 14,),
          InkWell(
            onTap: () {
              themeProvider.changeTheme(ThemeMode.light);
            },
            child:themeProvider.appTheme == ThemeMode.light ?
            getSelectedThemeItems(
                textTheme: AppLocalizations.of(context)!.light):
            getUnSelectedThemeItems (
                textTheme:AppLocalizations.of(context)!.light )
          ),
        ],
      ),
    );
  }

  Widget getSelectedThemeItems({required String textTheme}){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(textTheme,
          style: AppStyle.bold20Primary,),
        Icon(Icons.check,size: 35,color: AppColors.primaryColor,)
      ],
    );
  }
  Widget getUnSelectedThemeItems({required String textTheme}){
    return Text(textTheme,
      style: AppStyle.bold20Black,);

  }
}
