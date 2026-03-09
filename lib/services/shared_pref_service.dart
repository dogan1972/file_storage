import 'package:flutter_storage/model/mymodels.dart';
import 'package:flutter_storage/services/local_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceServices implements LocalStorageService {
  @override
  Future<void> verileriKaydet(UserInformation userInformation) async {
    final name = userInformation.isim;
    final preferences = await SharedPreferences.getInstance();
    preferences.setString("isim", name);
    preferences.setBool("ogrenci", userInformation.ogrenci);
    preferences.setInt("cinsiyet", userInformation.cinsiyet.index);
    preferences.setStringList("renkler", userInformation.renkler.toList());
  }

  @override
  Future<UserInformation> verileriOku() async {
    final preferences = await SharedPreferences.getInstance();
    var isim = preferences.getString("isim") ?? "";
    var ogrenci = preferences.getBool("ogrenci")!;
    var cinsiyet = Cinsiyet.values[preferences.getInt("cinsiyet") ?? 0];
    var renkler = preferences.getStringList("renkler") ?? <String>[];
    return UserInformation(
      isim: isim,
      cinsiyet: cinsiyet,
      renkler: renkler,
      ogrenci: ogrenci,
    );
  }
}
