import 'package:flutter/material.dart';
import 'package:islami_app/core/extensions/context_ext.dart';
import 'package:islami_app/core/resourses/assets_manager.dart';
import 'package:islami_app/core/resourses/colors_manager.dart';
import 'package:islami_app/features/main_layout/quran/most_recent_sura_item.dart';
import 'package:islami_app/features/main_layout/quran/most_recent_widget.dart';
import 'package:islami_app/features/main_layout/quran/sura_item.dart';
import 'package:islami_app/models/sura_model.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<SuraModel> filteredList = SuraModel.suras;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageAssets.quranBackground),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  child: Image.asset(ImageAssets.logo),
                ),
                SizedBox(height: 21),
                TextField(
                  onChanged: (input) {
                    filterSurasBySearchKey(input);
                  },
                  cursorColor: ColorsManager.gold,
                  style: TextStyle(
                    fontSize: 18,
                    color: ColorsManager.gold,
                    fontWeight: FontWeight.w400,
                  ),
                  decoration: InputDecoration(
                    prefixIcon: ImageIcon(AssetImage(IconsAssets.quranIcon)),
                    prefixIconColor: ColorsManager.gold,
                    labelText: "Sura name",
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: ColorsManager.gold,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(
                        color: ColorsManager.gold,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(
                        color: ColorsManager.gold,
                        width: 1,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Most Recently",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.ofWhite,
                  ),
                ),
                SizedBox(height: 10),
                MostRecentWidget(),
                SizedBox(height: 10),
                Text(
                  "Suras list",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: ColorsManager.ofWhite,
                  ),
                ),
                SizedBox(height: 10),
                ListView.separated(
                  padding: EdgeInsets.zero,
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  separatorBuilder: (context, index) => Divider(
                    thickness: 1,
                    color: ColorsManager.white,
                    endIndent: 20,
                    indent: 20,
                  ),
                  itemBuilder: (context, index) =>
                      SuraItem(sura: filteredList[index]),
                  itemCount: filteredList.length,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void filterSurasBySearchKey(String searchKey) {
    filteredList = SuraModel.suras
        .where(
          (suras) =>
              suras.suraNameEn.toLowerCase().contains(
                searchKey.toLowerCase(),
              ) ||
              suras.suraNameAr.contains(searchKey),
        )
        .toList();
    setState(() {});
  }
}
