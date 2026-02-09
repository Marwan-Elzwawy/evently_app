import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../provider/app_theme-provider.dart';

class NewDateTimeWidget extends StatelessWidget {
  Widget iconDateOrTime;
  String dateOrTimeText;
  String chooseDateOrTime;
  VoidCallback onChooseDateOrTime;

  NewDateTimeWidget({
    super.key,
    required this.iconDateOrTime,
    required this.dateOrTimeText,
    required this.chooseDateOrTime,
    required this.onChooseDateOrTime,
  });

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Row(
      spacing: width * 0.04,
      children: [
        iconDateOrTime,
        Text(dateOrTimeText, style: Theme.of(context).textTheme.headlineLarge),
        Spacer(),
        TextButton(
          onPressed: onChooseDateOrTime,
          child: Text(
            chooseDateOrTime,
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ),
      ],
    );
  }
}
