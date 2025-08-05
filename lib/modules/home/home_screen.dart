import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/asset_manager.dart';
import '../../core/color_manager.dart';
import '../../core/resources/hadith_tab.dart';
import '../../core/resources/prayer_time_tab.dart';
import '../../core/resources/quran_tab.dart';
import '../../core/resources/radio_tab.dart';
import '../../core/resources/sebha_tab.dart';
import '../../core/string_manager.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "home";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  List<Widget> tabs = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    PrayerTimeTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: ColorManager.background,
      bottomNavigationBar: NavigationBar(
        labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
        backgroundColor: ColorManager.navBarColor,
        indicatorColor: ColorManager.background.withOpacity(0.6),
        selectedIndex: selectedIndex,
        onDestinationSelected: (newIndex) {
          setState(() {
            selectedIndex = newIndex;
          });
        },
        destinations: [
          NavigationDestination(
            icon: SvgPicture.asset(AssetManager.QuranIcon),
            label: StringsManager.quran,
            selectedIcon: SvgPicture.asset(AssetManager.QuranSelectedIcon),
          ),
          NavigationDestination(
            icon: SvgPicture.asset(AssetManager.hadethIcon),
            label: StringsManager.hadeth,
            selectedIcon: SvgPicture.asset(AssetManager.hadethSelectedIcon),
          ),
          NavigationDestination(
            icon: SvgPicture.asset(AssetManager.SebhaIcon),
            label: StringsManager.sebha,
            selectedIcon: SvgPicture.asset(AssetManager.SebhaSelectedIcon),
          ),
          NavigationDestination(
            icon: SvgPicture.asset(AssetManager.radioIcon),
            label: StringsManager.radio,
            selectedIcon: SvgPicture.asset(AssetManager.radioSelectedIcon),
          ),
          NavigationDestination(
            icon: SvgPicture.asset(AssetManager.TimeIcon),
            label: StringsManager.time,
            selectedIcon: SvgPicture.asset(AssetManager.TimeSelectedIcon),
          ),
        ],
      ),
      body: tabs[selectedIndex],
    );
  }
}
