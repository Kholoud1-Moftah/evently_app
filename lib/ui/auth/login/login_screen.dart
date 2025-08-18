import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/ui/home/taps/widgets/custom_elevated_button.dart';
import 'package:evently_app/ui/home/taps/widgets/custom_text_form_field.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:evently_app/utils/app_style.dart';
import 'package:flutter/material.dart';

import '../../home/taps/widgets/custom_language_country.dart';

class LoginScreen extends StatefulWidget {
   LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
   TextEditingController  emailController = TextEditingController(text: 'kholoud@gmail.com');

   TextEditingController  passwordController = TextEditingController(text: '123456');

   var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
           // crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: height*0.02,),
              Image.asset(AppAssets.loginLogoIcon,
              height: height*0.20,),
              SizedBox(height: height*0.02,),
              Form(
                key: formKey ,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(onPressed: () {
                            // todo navigate to password screen
                          },
                            child: Text(AppLocalizations.of(context)!.forget_password,
                              style: AppStyle.bold16Primary.copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.primaryColor,
                              ),
                            ),),],),
                      SizedBox(height: height*0.02,),
                      CustomElevatedButton(text: AppLocalizations.of(context)!.login,
                        onPressed: () {
                           login();
                        },),
                      SizedBox(height: height*0.02,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(AppLocalizations.of(context)!.dont_have_account,
                            style:AppStyle.bold16Black ,),
                          SizedBox(width: width*0.02,),
                          InkWell(
                            onTap: () {
                              // todo navigate to register screen
                              Navigator.of(context).pushNamed(AppRoutes.registerRouteName);
                            },
                            child: Text(AppLocalizations.of(context)!.create_account,
                              style: AppStyle.bold16Primary.copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height*0.02,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Divider(
                              indent: width*0.10,
                              endIndent: width*0.04,
                              thickness: 2,
                              color: AppColors.primaryColor,

                            ),
                          ),
                          Text(AppLocalizations.of(context)!.or,
                            style: AppStyle.medium16Primary,),
                          Expanded(
                            child: Divider(
                              indent: width*0.04,
                              endIndent: width*0.10,
                              thickness: 2,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height*0.02,),
                      CustomElevatedButton(
                        text: AppLocalizations.of(context)!.login_with_google,
                        onPressed: () {
                        login();
                        },
                        backgroundColor: AppColors.transparentColor,
                        textStyle: AppStyle.medium20Primary,
                        icon: true,
                        iconWidget: Image.asset(AppAssets.googleIcon),

                        ),
                    ],
                  ),
              ),
              SizedBox(height: height*0.02,),
              CustomLanguageCountry(),
            ],
          ),
        ),
      ),
    );
  }

  void login() {
if(formKey.currentState?.validate() == true){
  Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
// todo: login
}
  }
}
