import 'package:evently_app/home/widget/custom_elevated_button.dart';
import 'package:evently_app/home/widget/custom_text_field.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:evently_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/app_theme-provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Image.asset(
          themeProvider.isDarkMode()
              ? AppAssets.titleDark
              : AppAssets.titleLight,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.04,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: height * 0.02,
            children: [
              Text(
                AppLocalizations.of(context)!.login_to_your_account,
                style: themeProvider.isDarkMode()
                    ? AppStyles.semi24WhiteDark
                    : AppStyles.semi24mainLight,
              ),
              CustomTextField(
                filled: true,
                fillColor: themeProvider.isDarkMode()
                    ? AppColors.darkBlueColor
                    : AppColors.whiteColor,
                borderSide: themeProvider.isDarkMode()
                    ? AppColors.strokeDark
                    : AppColors.strokeLight,
                hintText: AppLocalizations.of(context)!.enter_your_email,
                hintStyle: themeProvider.isDarkMode()
                    ? AppStyles.regular14Dark
                    : AppStyles.regular14Light,
                prefixIcon: Icon(
                  Icons.mail_outline_outlined,
                  color: AppColors.disableColor,
                ),
              ),
              CustomTextField(
                filled: true,
                fillColor: themeProvider.isDarkMode()
                    ? AppColors.darkBlueColor
                    : AppColors.whiteColor,
                borderSide: themeProvider.isDarkMode()
                    ? AppColors.strokeDark
                    : AppColors.strokeLight,
                hintText: AppLocalizations.of(context)!.enter_your_password,
                hintStyle: themeProvider.isDarkMode()
                    ? AppStyles.regular14Dark
                    : AppStyles.regular14Light,
                prefixIcon: Icon(
                  Icons.lock_open_outlined,
                  color: AppColors.disableColor,
                ),
                suffixIcon: Icon(
                  Icons.visibility_off,
                  color: AppColors.disableColor,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(
                        context,
                      ).pushNamed(AppRoutes.passwordRouteName);
                    },
                    child: Text(
                      '${AppLocalizations.of(context)!.forget_password}?',
                      textAlign: TextAlign.end,
                      style: themeProvider.isDarkMode()
                          ? AppStyles.semi16mainDark
                          : AppStyles.semi16mainLight,
                    ),
                  ),
                ],
              ),
              SizedBox(height: height * 0.01),
              CustomElevatedButton(
                onPressed: () {
                  login(context);
                },
                backgroundColor: themeProvider.isDarkMode()
                    ? AppColors.mainDark
                    : AppColors.mainLight,
                child: Text(
                  AppLocalizations.of(context)!.login,
                  style: AppStyles.medium20White,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppLocalizations.of(context)!.do_not_have_an_account,
                    style: themeProvider.isDarkMode()
                        ? AppStyles.semi14geyDark
                        : AppStyles.semi14geyLight,
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(
                        context,
                      ).pushReplacementNamed(AppRoutes.registerRouteName);
                    },
                    child: Text(
                      AppLocalizations.of(context)!.signup,
                      style: themeProvider.isDarkMode()
                          ? AppStyles.semi16mainDark.copyWith(
                              decorationColor: AppColors.mainDark,
                              decoration: TextDecoration.underline,
                            )
                          : AppStyles.semi16mainLight.copyWith(
                              decorationColor: AppColors.mainLight,
                              decoration: TextDecoration.underline,
                            ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: themeProvider.isDarkMode()
                          ? AppColors.strokeDark
                          : AppColors.strokeLight,
                      thickness: 1,
                      indent: width * 0.02,
                      endIndent: width * 0.06,
                    ),
                  ),
                  Text(
                    AppLocalizations.of(context)!.or,
                    textAlign: TextAlign.center,
                    style: themeProvider.isDarkMode()
                        ? AppStyles.semi16mainDark
                        : AppStyles.semi16mainLight,
                  ),
                  Expanded(
                    child: Divider(
                      color: themeProvider.isDarkMode()
                          ? AppColors.strokeDark
                          : AppColors.strokeLight,
                      thickness: 1,
                      indent: width * 0.06,
                      endIndent: width * 0.02,
                    ),
                  ),
                ],
              ),
              CustomElevatedButton(
                onPressed: () {
                  login(context);
                },
                backgroundColor: themeProvider.isDarkMode()
                    ? AppColors.darkBlueColor
                    : AppColors.whiteColor,
                borderColor: themeProvider.isDarkMode()
                    ? AppColors.strokeDark
                    : AppColors.strokeLight,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: width * 0.04,
                  children: [
                    Image.asset(AppAssets.google),
                    Text(
                      AppLocalizations.of(context)!.login_with_google,
                      style: themeProvider.isDarkMode()
                          ? AppStyles.medium18MainDark
                          : AppStyles.medium18MainLight,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void login(BuildContext context) {
    Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
  }
}
