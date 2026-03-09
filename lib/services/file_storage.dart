import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_storage/model/mymodels.dart';
import 'package:flutter_storage/services/local_storage_service.dart';
import 'package:path_provider/path_provider.dart';

class FileStorageService implements LocalStorageService {
  Future<String> getFilePath() async {
    var filePath = await getApplicationDocumentsDirectory();
    debugPrint("Dosya yeri: ${filePath.path.toString()}");
    return filePath.path;
  }

  FileStorageService() {
    _createFile();
  }
  Future<File> _createFile() async {
    var file = File("${await getFilePath()}/info.json");
    return file;
  }

  @override
  Future<void> verileriKaydet(UserInformation userInformation) async {
    var file = await _createFile();
    await file.writeAsString(jsonEncode(userInformation));
  }

  @override
  Future<UserInformation> verileriOku() async {
    try {
      var file = await _createFile();
      var dosyaStringIcerik = await file.readAsString();
      var json = jsonDecode(dosyaStringIcerik);
      return UserInformation.fromJson(json);
    } catch (e) {
      debugPrint("Hata: ${e.toString()}");
      return UserInformation(
        isim: "",
        cinsiyet: Cinsiyet.KADIN,
        renkler: [],
        ogrenci: false,
      );
    }
  }
}
