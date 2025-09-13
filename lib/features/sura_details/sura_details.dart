import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/resourses/assets_manager.dart';
import 'package:islami_app/core/resourses/colors_manager.dart';
import 'package:islami_app/models/sura_model.dart';

import '../../core/prefs_manager.dart';

class SuraDetails extends StatefulWidget {
  const SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  late SuraModel suraArgument;
  String suraContent = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    suraArgument = ModalRoute.of(context)?.settings.arguments as SuraModel;
    PrefsManager.addSuraIndex(suraArgument.suraIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(suraArgument.suraNameEn)),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(ImageAssets.leftCorner),
                Text(
                  suraArgument.suraNameAr,
                  style: TextStyle(
                    color: ColorsManager.gold,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Image.asset(ImageAssets.rightCorner),
              ],
            ),
            Expanded(
              child: suraContent.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(
                        color: ColorsManager.gold,
                      ),
                    )
                  : SingleChildScrollView(
                      child: Text(
                        suraContent,
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: ColorsManager.gold,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
            ),
            Image.asset(ImageAssets.bottomDecoration),
          ],
        ),
      ),
    );
  }

  Future<void> loadSurasContent(String suraIndex) async {
    String filePath = "assets/files/suras/$suraIndex.txt";
    String fileContent = await rootBundle.loadString(filePath);
    suraContent = fileContent;
    List<String> surasLines = fileContent.split('\n');
    for (int i = 0; i < surasLines.length; i++) {
      surasLines[i] += '[${i + 1}] ';
      suraContent = surasLines.join();
    }
    setState(() {});
  }
}
