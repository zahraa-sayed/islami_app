import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/resourses/assets_manager.dart';
import 'package:islami_app/core/resourses/colors_manager.dart';
import 'package:islami_app/models/hadith_model.dart';

class HadithItem extends StatefulWidget {
  const HadithItem({super.key, required this.index});

  final int index;

  @override
  State<HadithItem> createState() => _HadithItemState();
}

class _HadithItemState extends State<HadithItem> {
  HadithModel? hadith;

  @override
  void initState() {
    super.initState();
    loadHadith(widget.index);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.only(right: 12.0, left: 12.0, top: 12.0),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(ImageAssets.hadithCardBackground)),
        color: ColorsManager.gold,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    ImageAssets.leftHadithCorner,
                    color: ColorsManager.black,
                  ),
                  Image.asset(
                    ImageAssets.rightHadithCorner,
                    color: ColorsManager.black,
                  ),
                ],
              ),
              Text(
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                hadith?.title ?? '',
                style: TextStyle(
                  color: ColorsManager.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ],
          ),
          Expanded(
            child: hadith == null
                ? Center(
                    child: CircularProgressIndicator(
                      color: ColorsManager.black,
                    ),
                  )
                : SingleChildScrollView(
                  child: Text(
                      hadith!.content,
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontSize: 16,
                        color: ColorsManager.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                ),
          ),
          Image.asset(ImageAssets.bottomHadithDecoration),
        ],
      ),
    );
  }

  Future<void> loadHadith(int index) async {
    String filePath = "assets/files/hadith/h$index.txt";
    String fileContent = await rootBundle.loadString(filePath);
    List<String> hadithLines = fileContent.split("\n");
    String title = hadithLines[0];
    hadithLines.removeAt(0);
    String content = hadithLines.join("\n");
    hadith = HadithModel(title: title, content: content);
    setState(() {});
  }
}
