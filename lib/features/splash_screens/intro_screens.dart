import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'package:islami_app/core/resourses/assets_manager.dart';
import 'package:islami_app/core/resourses/colors_manager.dart';
import 'package:islami_app/features/main_layout/main_layout.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  static const routeName = 'onboardingScreen';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final CarouselController _controller = CarouselController();
  int activeIndex = 0;

  final List<Map<String, String>> pages = [
    {
      "title": "Welcome To Islami App",
      "desc": "We Are Very Excited To Have You In Our Community",
      "image": ImageAssets.splash1,
    },
    {
      "title": "Read Quran Easily",
      "desc": "Access all Surahs and Hadith in one place",
      "image": ImageAssets.splash2,
    },
    {
      "title": "Stay Connected Spiritually",
      "desc": "Enjoy features that support your daily worship",
      "image": ImageAssets.splash3,
    },
    {
      "title": "Bearish",
      "desc": "Praise the name of your Lord, the Most High",
      "image": ImageAssets.splash4,
    },
    {
      "title": "Holy Quran Radio",
      "desc": "You can listen to the Holy Quran Radio through the application for free and easily",
      "image": ImageAssets.splash5,
    },
  ];

  Future<void> _finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("seenOnboarding", true);
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => MainLayout()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 20),
              child: Center(
                child: Image.asset(
                  ImageAssets.logo,
                  height: 100,
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: CarouselSlider.builder(
                //carouselController: _controller,
                itemCount: pages.length,
                options: CarouselOptions(
                  height: double.infinity,
                  viewportFraction: 1,
                  enableInfiniteScroll: false,
                  onPageChanged: (index, reason) {
                    setState(() => activeIndex = index);
                  },
                ),
                itemBuilder: (context, index, realIndex) {
                  final page = pages[index];
                  return buildPage(
                    title: page["title"]!,
                    description: page["desc"]!,
                    image: AssetImage(page["image"]!),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Column(
                children: [
                  AnimatedSmoothIndicator(
                    activeIndex: activeIndex,
                    count: pages.length,
                    effect: ExpandingDotsEffect(
                      dotHeight: 8,
                      dotWidth: 8,
                      activeDotColor: ColorsManager.gold,
                      dotColor: ColorsManager.white,
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (activeIndex == pages.length - 1) {
                        _finishOnboarding();
                      } else {
                        setState(() => activeIndex++);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorsManager.gold,
                      foregroundColor: ColorsManager.black,
                      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: Text(
                      activeIndex == pages.length - 1 ? "Get Started" : "Next",
                    ),
                  ),

                  TextButton(
                    onPressed: () async {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.clear();
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("")),
                      );
                    },
                    child: Text(
                      "Reset Onboarding",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPage({
    required String title,
    required String description,
    required ImageProvider image,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Spacer(),
          Image(image: image, height: 250),
          SizedBox(height: 30),
          Text(
            title,
            style: TextStyle(
              fontSize: 22,
              color: ColorsManager.gold,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: ColorsManager.white,
            ),
          ),
          Spacer(),
        ],
      ),
    );
  }
}
