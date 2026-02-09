import 'package:evently_app/home/tabs/profile/language/language_bottom_sheet.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../../provider/app_theme-provider.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  static const String routeName = 'profile_tab';

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.04,
        ),
        child: Column(
          spacing: height * 0.02,
          children: [
            Image.asset(AppAssets.routeLogo),
            Text(
              'Route Academy',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(
              'routeacademy.route@gmail.com',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            SizedBox(height: height * 0.02),
            Container(
              decoration: BoxDecoration(
                color: themeProvider.isDarkMode()
                    ? AppColors.darkBlueColor
                    : AppColors.whiteColor,
                border: Border.all(
                  color: themeProvider.isDarkMode()
                      ? AppColors.strokeDark
                      : AppColors.strokeLight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.dark_mode,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    Switch(
                      value: themeProvider.isDarkMode(),
                      activeThumbColor: AppColors.whiteColor,
                      activeTrackColor: AppColors.mainDark,
                      inactiveTrackColor: AppColors.disableColor,
                      inactiveThumbColor: AppColors.whiteColor,
                      trackOutlineColor: WidgetStatePropertyAll(
                        Colors.transparent,
                      ),
                      onChanged: (selected) {
                        themeProvider.changeTheme(
                          selected ? ThemeMode.dark : ThemeMode.light,
                        );
                        setState(() {});
                      },
                    ),
                  ],
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: themeProvider.isDarkMode()
                    ? AppColors.darkBlueColor
                    : AppColors.whiteColor,
                border: Border.all(
                  color: themeProvider.isDarkMode()
                      ? AppColors.strokeDark
                      : AppColors.strokeLight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.language,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    IconButton(
                      onPressed: () {
                        showLanguageBottomSheet();
                      },
                      icon: Icon(
                        Icons.arrow_forward_ios_outlined,
                        color: themeProvider.isDarkMode()
                            ? AppColors.mainDark
                            : AppColors.mainLight,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: themeProvider.isDarkMode()
                    ? AppColors.darkBlueColor
                    : AppColors.whiteColor,
                border: Border.all(
                  color: themeProvider.isDarkMode()
                      ? AppColors.strokeDark
                      : AppColors.strokeLight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.log_out,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    IconButton(
                      onPressed: () {
                        ;
                      },
                      icon: Icon(Icons.logout, color: AppColors.redColor),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showLanguageBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => LanguageBottomSheet(),
    );
  }

  void showThemeBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => LanguageBottomSheet(),
    );
  }
}
