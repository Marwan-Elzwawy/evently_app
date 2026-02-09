import 'package:evently_app/home/tabs/add_event/new_date_time_widget.dart';
import 'package:evently_app/home/tabs/home/widget/tab_widget.dart';
import 'package:evently_app/home/widget/custom_text_field.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/utils/app_assets.dart';
import 'package:evently_app/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../provider/app_language_provider.dart';
import '../../../provider/app_theme-provider.dart';
import '../../../utils/app_colors.dart';
import '../../widget/custom_elevated_button.dart';

class AddEvent extends StatefulWidget {
  AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  int selectedIndex = 0;
  List<String> eventImagesLight = [
    AppAssets.sportLight,
    AppAssets.birthdayLight,
    AppAssets.meetingLight,
    AppAssets.bookLight,
    AppAssets.exhibitionLight,
  ];
  List<String> eventImagesDark = [
    AppAssets.sportDark,
    AppAssets.birthdayDark,
    AppAssets.meetingDark,
    AppAssets.bookDark,
    AppAssets.exhibitionDark,
  ];
  String title = '';
  String description = '';
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    List<String> eventList = [
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.book_club,
      AppLocalizations.of(context)!.exhibition,
    ];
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
          AppLocalizations.of(context)!.add_event,
          style: themeProvider.isDarkMode()
              ? AppStyles.medium18White
              : AppStyles.medium18Black,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.01,
          ),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: height * 0.02,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: themeProvider.isDarkMode()
                          ? AppColors.strokeDark
                          : AppColors.strokeLight,
                    ),
                  ),
                  child: Image.asset(
                    themeProvider.isDarkMode()
                        ? eventImagesDark[selectedIndex]
                        : eventImagesLight[selectedIndex],
                  ),
                ),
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
                    labelPadding: EdgeInsets.symmetric(
                      horizontal: width * 0.02,
                    ),
                    tabAlignment: TabAlignment.start,
                    tabs: eventList.map((eventName) {
                      return TabWidget(
                        isSelected:
                            selectedIndex == eventList.indexOf(eventName),
                        eventName: eventName,
                      );
                    }).toList(),
                  ),
                ),
                Text(
                  AppLocalizations.of(context)!.title,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                CustomTextField(
                  hintText: AppLocalizations.of(context)!.event_title,
                  hintStyle: Theme.of(context).textTheme.headlineSmall,
                  onChanged: (newValue) {
                    title = newValue;
                  },
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return "Please Enter Event title";
                    }
                    return null;
                  },
                  filled: true,
                  fillColor: themeProvider.isDarkMode()
                      ? AppColors.darkBlueColor
                      : AppColors.whiteColor,
                  borderSide: themeProvider.isDarkMode()
                      ? AppColors.strokeDark
                      : AppColors.strokeLight,
                ),
                Text(
                  AppLocalizations.of(context)!.description,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                CustomTextField(
                  maxLines: 4,
                  hintText: AppLocalizations.of(context)!.event_description,
                  hintStyle: Theme.of(context).textTheme.headlineSmall,
                  onChanged: (newValue) {
                    description = newValue;
                  },
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return "Please Enter Event description";
                    }
                    return null;
                  },
                  filled: true,
                  fillColor: themeProvider.isDarkMode()
                      ? AppColors.darkBlueColor
                      : AppColors.whiteColor,
                  borderSide: themeProvider.isDarkMode()
                      ? AppColors.strokeDark
                      : AppColors.strokeLight,
                ),
                NewDateTimeWidget(
                  iconDateOrTime: Icon(
                    Icons.date_range_outlined,
                    color: themeProvider.isDarkMode()
                        ? AppColors.mainDark
                        : AppColors.mainLight,
                  ),
                  dateOrTimeText: AppLocalizations.of(context)!.event_date,
                  chooseDateOrTime: AppLocalizations.of(context)!.choose_date,
                  onChooseDateOrTime: chooseDate,
                ),
                NewDateTimeWidget(
                  iconDateOrTime: Icon(
                    Icons.access_time_outlined,
                    color: themeProvider.isDarkMode()
                        ? AppColors.mainDark
                        : AppColors.mainLight,
                  ),
                  dateOrTimeText: AppLocalizations.of(context)!.event_time,
                  chooseDateOrTime: AppLocalizations.of(context)!.choose_time,
                  onChooseDateOrTime: chooseTime,
                ),
                CustomElevatedButton(
                  onPressed: () {
                    addEvent();
                  },
                  backgroundColor: themeProvider.isDarkMode()
                      ? AppColors.mainDark
                      : AppColors.mainLight,
                  child: Text(
                    AppLocalizations.of(context)!.add_event,
                    style: AppStyles.medium20White,
                  ),
                ),
                SizedBox(height: height * 0.02),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void chooseDate() {}

  void chooseTime() {}

  void addEvent() {
    if (formKey.currentState?.validate() == true) {
      /// add event to fireStore
    }
  }
}
