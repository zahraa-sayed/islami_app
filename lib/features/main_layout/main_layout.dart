import 'package:flutter/material.dart';
import 'package:islami_app/core/resourses/assets_manager.dart';
import 'package:islami_app/core/resourses/colors_manager.dart';
import 'package:islami_app/features/main_layout/hadith/hadith_tab.dart';
import 'package:islami_app/features/main_layout/quran/quran_tab.dart';
import 'package:islami_app/features/main_layout/radio/radio_tab.dart';
import 'package:islami_app/features/main_layout/sebha/sebha_tab.dart';
import 'package:islami_app/features/main_layout/time/time_tab.dart';

class MainLayout extends StatefulWidget {
  MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  List<Widget> tabs = [
    QuranTab(),
    HadithTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: tabs[selectedIndex],
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  BottomNavigationBar _buildBottomNavBar() {
    return BottomNavigationBar(
      onTap: (newIndex) {
        selectedIndex = newIndex;
        setState(() {});
      },
      backgroundColor: ColorsManager.gold,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: ColorsManager.white,
      unselectedItemColor: Colors.black,
      currentIndex: selectedIndex,
      items: [
        BottomNavigationBarItem(
          activeIcon: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(IconsAssets.rectangleIcon),
              Image.asset(IconsAssets.quranIcon, color: Colors.white),
            ],
          ),
          icon: Image.asset(IconsAssets.quranIcon, color: Colors.black),
          label: "Quran",
        ),
        BottomNavigationBarItem(
          activeIcon: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(IconsAssets.rectangleIcon),
              Image.asset(IconsAssets.hadithIcon, color: Colors.white),
            ],
          ),
          icon: Image.asset(IconsAssets.hadithIcon, color: Colors.black),
          label: "Hadith",
        ),
        BottomNavigationBarItem(
          activeIcon: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(IconsAssets.rectangleIcon),
              Image.asset(IconsAssets.sebhaIcon, color: Colors.white),
            ],
          ),
          icon: Image.asset(IconsAssets.sebhaIcon, color: Colors.black),
          label: "Sebha",
        ),
        BottomNavigationBarItem(
          activeIcon: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(IconsAssets.rectangleIcon),
              Image.asset(IconsAssets.radioIcon, color: Colors.white),
            ],
          ),
          icon: Image.asset(IconsAssets.radioIcon, color: Colors.black),
          label: "Radio",
        ),
        BottomNavigationBarItem(
          activeIcon: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(IconsAssets.rectangleIcon),
              Image.asset(IconsAssets.timeIcon, color: Colors.white),
            ],
          ),
          icon: Image.asset(IconsAssets.timeIcon, color: Colors.black),
          label: "Time",
        ),
      ],
    );
  }
}
