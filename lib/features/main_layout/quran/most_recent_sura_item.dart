import 'package:flutter/material.dart';
import 'package:islami_app/core/resourses/assets_manager.dart';
import 'package:islami_app/core/resourses/colors_manager.dart';
import 'package:islami_app/models/sura_model.dart';

class MostRecentSuraItem extends StatelessWidget {
  const MostRecentSuraItem({super.key, required this.sura});
  final SuraModel sura;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 17, vertical: 12),
      decoration: BoxDecoration(
        color: ColorsManager.gold,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(sura.suraNameEn, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),),
              Text(sura.suraNameAr, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),),
              Text('${sura.versesNum}-Verses', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),),
            ],
          ),
          Image.asset(ImageAssets.mostRecentImage),
        ],
      ),
    );
  }
}
