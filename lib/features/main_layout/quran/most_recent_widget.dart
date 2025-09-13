import 'package:flutter/material.dart';
import 'package:islami_app/core/extensions/context_ext.dart';
import 'package:islami_app/core/prefs_manager.dart';
import 'package:islami_app/models/sura_model.dart';
import 'most_recent_sura_item.dart';

class MostRecentWidget extends StatefulWidget {
  const MostRecentWidget({super.key});

  @override
  State<MostRecentWidget> createState() => _MostRecentWidgetState();
}

class _MostRecentWidgetState extends State<MostRecentWidget> {
  fetchMostRecent() async {
    mostRecentSuras = await PrefsManager.getMostRecentSuras();
    print("Recent suras loaded: ${mostRecentSuras.length}");
    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchMostRecent();
  }

  List<SuraModel> mostRecentSuras = [];

  @override
  Widget build(BuildContext context) {
    if (mostRecentSuras.isEmpty) {
      return Center(
        child: Text(
          "No recent suras",
          style: TextStyle(color: Colors.white),
        ),
      );
    }

    return SizedBox(
      height: context.getHeight * 0.18,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(width: 5),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) =>
            MostRecentSuraItem(sura: mostRecentSuras[index]),
        itemCount: mostRecentSuras.length,
      ),
    );
  }
}
