import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../provider/app_theme-provider.dart';

class EventItem extends StatelessWidget {
  const EventItem({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Container(
      height: height * 0.25,
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.02,
        vertical: height * 0.01,
      ),
      margin: EdgeInsets.symmetric(horizontal: width * 0.04),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: themeProvider.isDarkMode()
              ? AppColors.strokeDark
              : AppColors.strokeLight,
        ),
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(
            themeProvider.isDarkMode()
                ? AppAssets.sportDark
                : AppAssets.sportLight,
          ),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.02,
              vertical: height * 0.01,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: themeProvider.isDarkMode()
                  ? AppColors.backgroundDark
                  : AppColors.backgroundLight,
              border: Border.all(
                color: themeProvider.isDarkMode()
                    ? AppColors.strokeDark
                    : AppColors.strokeLight,
              ),
            ),
            child: Text(
              '21 Jan',
              style: themeProvider.isDarkMode()
                  ? AppStyles.semi16mainDark
                  : AppStyles.semi16mainLight,
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: width * 0.02),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: themeProvider.isDarkMode()
                  ? AppColors.backgroundDark
                  : AppColors.backgroundLight,
              border: Border.all(
                color: themeProvider.isDarkMode()
                    ? AppColors.strokeDark
                    : AppColors.strokeLight,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'This is a Birthday Party ',
                  style: themeProvider.isDarkMode()
                      ? AppStyles.medium16White
                      : AppStyles.medium16Black,
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.favorite,
                    color: themeProvider.isDarkMode()
                        ? AppColors.mainDark
                        : AppColors.mainLight,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
