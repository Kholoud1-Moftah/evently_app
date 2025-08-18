import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../providers/app_language_provider.dart';
import '../../providers/app_theme_provider.dart';


class IntroScreen1 extends StatelessWidget {
  const IntroScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final size = MediaQuery.of(context).size;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final languageProvider = Provider.of<AppLanguageProvider>(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Logo + Title
              const SizedBox(height: 20),
              Image.asset(
                'assets/images/intro_logo.png', // غيّري حسب لوجو تطبيقك
                height: 60,
              ),

              const SizedBox(height: 20),
              // Illustration
              Image.asset(
                'assets/images/intro_image.png', // نفس اللي في الصورة
                height: size.height * 0.35,
              ),

              // Title + Description
              Column(
                children: [
                  Text(
                    "Personalize Your Experience",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColors.blackColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),

              // Language + Theme Toggle
              Column(
                children: [
                  const SizedBox(height: 10),

                  // Language
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(AppLocalizations.of(context)!.language,
                          style: GoogleFonts.poppins(
                              fontSize: 16, fontWeight: FontWeight.w500)),
                      Container(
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
                                  .changeLanguage(AppLocalizations.of(context)!.english),
                              child: Image.asset(
                                'assets/images/EG.png',
                                width: 34,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Theme
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(AppLocalizations.of(context)!.theme,
                          style: GoogleFonts.poppins(
                              fontSize: 16, fontWeight: FontWeight.w500)),
                      Switch(
                        value: themeProvider.appTheme == ThemeMode.dark,
                        onChanged: (value) =>
                            themeProvider.changeTheme(ThemeMode.dark),
                        activeColor: Theme.of(context).primaryColor,
                      ),
                    ],
                  ),
                ],
              ),

              // Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                  ),
                  onPressed: () {
                   Navigator.pushReplacementNamed(context, AppRoutes.homeRouteName);
                  },
                  child: Text(
                    AppLocalizations.of(context)!.lets_start,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
