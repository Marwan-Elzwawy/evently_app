import 'package:evently_app/home/tabs/favorite/favorite_tab.dart';
import 'package:evently_app/home/tabs/home/home_tab.dart';
import 'package:evently_app/home/tabs/profile/profile_tab.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/utils/app_colors.dart';
import 'package:evently_app/utils/app_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  static const String routeName = 'home_screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<Widget> tabList = [HomeTab(), FavoriteTab(), ProfileTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabList[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          selectedIndex = index;
          setState(() {});
        },
        items: [
          buildBottonNavBar(
            icon: CupertinoIcons.house,
            activeIcon: CupertinoIcons.house_fill,
            label: AppLocalizations.of(context)!.home,
          ),
          buildBottonNavBar(
            icon: Icons.favorite_border,
            activeIcon: Icons.favorite,
            label: AppLocalizations.of(context)!.favorite,
          ),
          buildBottonNavBar(
            icon: Icons.person_outline_outlined,
            activeIcon: Icons.person_sharp,
            label: AppLocalizations.of(context)!.profile,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(AppRoutes.addEventRouteName);
        },
        child: Icon(Icons.add, color: AppColors.whiteColor),
      ),
    );
  }

  BottomNavigationBarItem buildBottonNavBar({
    required IconData icon,
    required IconData activeIcon,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: Icon(icon),
      activeIcon: Icon(activeIcon),
      label: label,
    );
  }
}
