import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provider/app_theme-provider.dart';

class TabWidget extends StatelessWidget {
  bool isSelected;
  String eventName;

  TabWidget({super.key, required this.isSelected, required this.eventName});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.05,
        vertical: height * 0.015,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: isSelected
            ? (themeProvider.isDarkMode()
                  ? AppColors.mainDark
                  : AppColors.mainLight)
            : (themeProvider.isDarkMode()
                  ? Colors.transparent
                  : AppColors.whiteColor),
        border: Border.all(
          color: themeProvider.isDarkMode()
              ? AppColors.strokeDark
              : AppColors.strokeLight,
        ),
      ),
      child: Text(
        eventName,
        style: isSelected
            ? AppStyles.medium16White
            : (themeProvider.isDarkMode()
                  ? AppStyles.medium16White
                  : AppStyles.medium16Black),
      ),
    );
  }
}
