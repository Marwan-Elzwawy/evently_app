import 'package:evently_app/home/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../../provider/app_theme-provider.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import '../home/widget/event_item.dart';

class FavoriteTab extends StatelessWidget {
  const FavoriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        toolbarHeight: height * 0.13,
        title: CustomTextField(
          filled: true,
          fillColor: themeProvider.isDarkMode()
              ? AppColors.darkBlueColor
              : AppColors.whiteColor,
          borderSide: themeProvider.isDarkMode()
              ? AppColors.strokeDark
              : AppColors.strokeLight,
          hintText: AppLocalizations.of(context)!.search_for_event,
          hintStyle: themeProvider.isDarkMode()
              ? AppStyles.regular14Dark
              : AppStyles.regular14Light,
          suffixIcon: Icon(
            Icons.search,
            size: 30,
            color: themeProvider.isDarkMode()
                ? AppColors.mainDark
                : AppColors.mainLight,
          ),
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(vertical: height * 0.01),
        itemBuilder: (context, index) {
          return EventItem();
        },
        separatorBuilder: (context, index) {
          return SizedBox(height: height * 0.02);
        },
        itemCount: 20,
      ),
    );
  }
}
