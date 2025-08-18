import 'package:evently_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../providers/app_language_provider.dart';

class CustomLanguageCountry extends StatelessWidget {
  const CustomLanguageCountry({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width  = MediaQuery.of(context).size.width;
    final languageProvider = Provider.of<AppLanguageProvider>(context);
    return Container(
      width: width*0.22,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
              color: AppColors.primaryColor,
              width: 2
          )
      )  ,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () => languageProvider
                .changeLanguage(AppLocalizations.of(context)!.english),
            child: Image.asset(
              'assets/images/LR.png',
              width: 34,
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => languageProvider
                .changeLanguage(AppLocalizations.of(context)!.arabic),
            child: Image.asset(
              'assets/images/EG.png',
              width: 34,
            ),
          ),
        ],
      ),
    );
  }
}
