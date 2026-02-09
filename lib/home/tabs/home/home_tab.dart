import 'package:evently_app/home/tabs/home/widget/event_item.dart';
import 'package:evently_app/home/tabs/home/widget/tab_widget.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/provider/app_language_provider.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../provider/app_theme-provider.dart';

class HomeTab extends StatefulWidget {
  HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    List<String> eventList = [
      AppLocalizations.of(context)!.all,
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.workshop,
      AppLocalizations.of(context)!.book_club,
      AppLocalizations.of(context)!.exhibition,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        toolbarHeight: height * 0.18,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.welcome_back,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    Text(
                      'Route Academy',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
                Spacer(),
                Icon(
                  themeProvider.isDarkMode()
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                  color: themeProvider.isDarkMode()
                      ? AppColors.mainDark
                      : AppColors.mainLight,
                  size: 30,
                ),
                SizedBox(width: width * 0.04),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.03,
                    vertical: height * 0.01,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: themeProvider.isDarkMode()
                        ? AppColors.mainDark
                        : AppColors.mainLight,
                  ),
                  child: Text(
                    languageProvider.appLanguage.toUpperCase(),
                    style: AppStyles.medium16White,
                  ),
                ),
              ],
            ),
            SizedBox(height: height * 0.02),
            DefaultTabController(
              length: eventList.length,
              child: TabBar(
                isScrollable: true,
                onTap: (index) {
                  selectedIndex = index;
                  setState(() {});
                },
                dividerColor: Colors.transparent,
                indicator: BoxDecoration(color: Colors.transparent),
                labelPadding: EdgeInsets.symmetric(horizontal: width * 0.02),
                tabAlignment: TabAlignment.start,
                tabs: eventList.map((eventName) {
                  return TabWidget(
                    isSelected: selectedIndex == eventList.indexOf(eventName),
                    eventName: eventName,
                  );
                }).toList(),
              ),
            ),
          ],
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
