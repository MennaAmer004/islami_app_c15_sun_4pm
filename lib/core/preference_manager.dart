import 'package:islami_app/core/resources/constants.dart';
import 'package:islami_app/core/resources/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager {
  static late SharedPreferences prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static void saveRecentlySurasList(List<SuraModel> recently) {
    List<String> recentlyStringList = recently
        .map((sura) => sura.suraNameEn)
        .toList();
    prefs.setStringList("recently", recentlyStringList);
  }

  static List<SuraModel> getRecentlySurasList() {
    List<String> recentlyStringList = prefs.getStringList("recently") ?? [];
    List<SuraModel> suras = [];

    for (String name in recentlyStringList) {
      try {
        final suraModel = surasList.firstWhere(
          (sura) => sura.suraNameEn == name,
        );
        suras.add(suraModel);
      } catch (e) {}
    }
    return suras;
  }
}
