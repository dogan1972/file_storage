import 'dart:convert';

import 'package:flutter_storage/model/mymodels.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_storage/services/local_storage_service.dart';

class SecureStorageService implements LocalStorageService {
  late final FlutterSecureStorage preferences;

  @override
  Future<void> verileriKaydet(UserInformation userInformation) async {
    final name = userInformation.isim;
    await preferences.write(key: "isim", value: name);
    preferences.write(
      key: "ogrenci",
      value: userInformation.ogrenci.toString(),
    );
    await preferences.write(
      key: "cinsiyet",
      value: userInformation.cinsiyet.index.toString(),
    );
    await preferences.write(
      key: "renkler",
      value: jsonEncode(userInformation.renkler),
    );
  }

  @override
  Future<UserInformation> verileriOku() async {
    preferences = FlutterSecureStorage();
    var isim = await preferences.read(key: "isim") ?? "";
    var ogrenciString = await preferences.read(key: "ogrenci") ?? "false";
    var ogrenci = ogrenciString.toLowerCase() == "true" ? true : false;
    var cinsiyetString = await preferences.read(key: "cinsiyet") ?? "0";
    var cinsiyet = Cinsiyet.values[int.parse(cinsiyetString)];
    var renklerString = await preferences.read(key: "renkler");
    var renkler = renklerString == null
        ? <String>[]
        : List<String>.from(jsonDecode(renklerString));
    return UserInformation(
      isim: isim,
      cinsiyet: cinsiyet,
      renkler: renkler,
      ogrenci: ogrenci,
    );
  }
}
