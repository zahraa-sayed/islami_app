import 'package:islami_app/models/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager {
  static const String mostRecentKey = "most_recent_suras_index";
  static Future<void> addSuraIndex(String suraIndex) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex =
        prefs.getStringList(mostRecentKey) ?? [];
    mostRecentSurasIndex.remove(suraIndex);
    mostRecentSurasIndex.insert(0, suraIndex);
    if (mostRecentSurasIndex.length > 5) {
      mostRecentSurasIndex = mostRecentSurasIndex.sublist(0, 5);
    }
    await prefs.setStringList(mostRecentKey, mostRecentSurasIndex);
  }
  static Future<List<SuraModel>> getMostRecentSuras() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex =
        prefs.getStringList(mostRecentKey) ?? [];
    List<SuraModel> mostRecentSuras = [];
    for (int i = 0; i < mostRecentSurasIndex.length; i++) {
      int index = int.parse(mostRecentSurasIndex[i]);
      mostRecentSuras.add(SuraModel.suras[index]);
    }
    return mostRecentSuras;
  }
}
