// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';

enum Cinsiyet { KADIN, ERKEK, COCUK }

enum Renkler { SARI, KIRMIZI, MAVI, YESIL, PEMBE, BEYAZ }

class UserInformation {
  late final String isim;
  late final Cinsiyet cinsiyet;
  late final List<String> renkler;
  late final bool ogrenci;
  UserInformation({
    required this.isim,
    required this.cinsiyet,
    required this.renkler,
    required this.ogrenci,
  });
  Map<String, dynamic> toJson() {
    return {
      "isim": isim,
      "cinsiyet": cinsiyet.name,
      "renkler": renkler,
      "ogrenci": ogrenci,
    };
  }

  UserInformation.fromJson(Map<String, dynamic> json) {
    isim = json["isim"];
    cinsiyet = Cinsiyet.values.firstWhere(
      (element) => element.name.toString() == json["cinsiyet"],
    );
    renkler = List<String>.from(json["renkler"]);
    ogrenci = json["ogrenci"];
    debugPrint("$isim $cinsiyet $renkler $ogrenci");
  }
}
