import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/providers/app_language_provider.dart';
import 'package:evently_app/ui/home/taps/widgets/custom_elevated_button.dart';
import 'package:evently_app/ui/home/taps/widgets/custom_language_country.dart';
import 'package:evently_app/ui/home/taps/widgets/custom_text_form_field.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../utils/app_routes.dart';

class RegisterScreen extends StatefulWidget {
   RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
   TextEditingController  emailController = TextEditingController(text: 'kholoud@gmail.com');

   TextEditingController  passwordController = TextEditingController(text: '123456');

   TextEditingController  nameController = TextEditingController(text: 'kholoud moftah');

   TextEditingController  rePasswordController = TextEditingController(text: '123456');

   var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final languageProvider = Provider.of<AppLanguageProvider>(context);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.transparentColor,
        centerTitle: true,
        title: Text(AppLocalizations.of(context)!.register,
        style:  AppStyle.bold16Black,),
      ),
      body: SingleChildScrollView(
        child: Column(
          //crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
          //  SizedBox(height: height*0.02,),
            Image.asset(AppAssets.loginLogoIcon,
            height: height*0.20,),
            SizedBox(height: height*0.02,),
            Form(
              key: formKey ,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomTextFormField(
                      hintText:AppLocalizations.of(context)!.name ,
                      prefixIcon: Image.asset(AppAssets.nameIcon) ,
                      controller:nameController ,
                      validator: (text) {
                        if(text == null || text.trim().isEmpty){
                          return AppLocalizations.of(context)!.please_enter_name;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: height*0.02,),
                    CustomTextFormField(
                      hintText:AppLocalizations.of(context)!.email ,
                      prefixIcon: Image.asset(AppAssets.emailIcon) ,
                      keyboardType: TextInputType.emailAddress,
                      controller:emailController ,
                      validator: (text) {
                        if(text == null || text.trim().isEmpty){
                          return AppLocalizations.of(context)!.please_enter_email;
                        }

                        final bool emailValid =
                        RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                            .hasMatch(emailController.text.trim());
                        if(!emailValid){
                         return AppLocalizations.of(context)!.please_enter_valid_email;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: height*0.02,),
                    CustomTextFormField(
                      hintText:AppLocalizations.of(context)!.password ,
                      prefixIcon: Image.asset(AppAssets.passwordIcon) ,
                      suffixIcon:Image.asset(AppAssets.eayIcon) ,
                      keyboardType: TextInputType.number,
                      controller: passwordController,
                      obscureText: true,
                      validator: (text) {
                        if(text == null || text.trim().isEmpty){
                          return AppLocalizations.of(context)!.please_enter_password;
                        }
                        if(text.length < 6){
                          return AppLocalizations.of(context)!.password_must_be_at_least_6_chars;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: height*0.02,),
                    CustomTextFormField(
                      hintText:AppLocalizations.of(context)!.re_password ,
                      prefixIcon: Image.asset(AppAssets.passwordIcon) ,
                      suffixIcon:Image.asset(AppAssets.eayIcon) ,
                      keyboardType: TextInputType.number,
                      controller: rePasswordController,
                      obscureText: true,
                      validator: (text) {
                        if(text == null || text.trim().isEmpty){
                          return AppLocalizations.of(context)!.please_enter_re_password;
                        }
                        if(text.length < 6){
                          return AppLocalizations.of(context)!.password_must_be_at_least_6_chars;
                        }
                        if(passwordController.text != rePasswordController.text){
                          return AppLocalizations.of(context)!.re_password_do_not_match_password;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: height*0.02,),
                    CustomElevatedButton(
                      text: AppLocalizations.of(context)!.create_account,
                      onPressed: () {
                         register();
                      },),
                    SizedBox(height: height*0.02,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('${AppLocalizations.of(context)!.already_have_account}?',
                          style:AppStyle.bold16Black ,),
                        SizedBox(width: width*0.02,),
                        InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Text(AppLocalizations.of(context)!.login,
                            style: AppStyle.bold16Primary.copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],),
            ),
            SizedBox(height: height*0.02,),
            CustomLanguageCountry(),
          ],

        ),

      ),
    );
  }

  void register() {
if(formKey.currentState?.validate() == true){
  Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
}
  }
}
