import 'package:evently_app/home/widget/custom_elevated_button.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:evently_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/app_theme-provider.dart';
import '../../utils/app_colors.dart';

class PasswordScreen extends StatelessWidget {
  const PasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: themeProvider.isDarkMode()
                ? AppColors.whiteColor
                : AppColors.textLight,
          ),
        ),
        title: Text(
          AppLocalizations.of(context)!.forget_password,
          style: themeProvider.isDarkMode()
              ? AppStyles.medium18White
              : AppStyles.medium18Black,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: height * 0.02,
          children: [
            Image.asset(
              themeProvider.isDarkMode()
                  ? AppAssets.passwordDark
                  : AppAssets.passwordLight,
            ),
            CustomElevatedButton(
              onPressed: () {},
              backgroundColor: themeProvider.isDarkMode()
                  ? AppColors.mainDark
                  : AppColors.mainLight,
              child: Text(
                AppLocalizations.of(context)!.reset_password,
                style: AppStyles.medium20White,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
