import 'package:flutter/material.dart';
import 'package:flutter_storage/model/mymodels.dart';
import 'package:flutter_storage/services/file_storage.dart';
import 'package:flutter_storage/services/local_storage_service.dart';
// ignore: unused_import
import 'package:flutter_storage/services/secure_storage.dart';
// ignore: unused_import
import 'package:flutter_storage/services/shared_pref_service.dart';

class SharedPreferencesKullanimi extends StatefulWidget {
  const SharedPreferencesKullanimi({super.key});

  @override
  State<SharedPreferencesKullanimi> createState() =>
      _SharedPreferencesKullanimiState();
}

class _SharedPreferencesKullanimiState
    extends State<SharedPreferencesKullanimi> {
  var secilenCinsiyet = Cinsiyet.KADIN;
  late var secilenRenkler = <String>[];
  bool _ogrenci = false;
  final TextEditingController _nameController = TextEditingController();
  String get name => _nameController.text;
  /*   final preferenceService = SecureStorageService();
  final LocalStorageService preferenceService1 = SecureStorageService();
  final LocalStorageService preferenceService2 = SharedPreferenceServices(); */
  final LocalStorageService preferenceService3 = FileStorageService();

  @override
  void initState() {
    super.initState();
    _verileriOku();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shared Preferences Kullanımı',
      home: Scaffold(
        appBar: AppBar(title: const Text('Shared Preferences Kullanımı')),
        body: ListView(
          children: [
            ListTile(
              title: TextField(
                controller: _nameController,
                decoration: InputDecoration(labelText: "Adınızı giriniz"),
              ),
            ),
            Container(
              color: Colors.amber,
              width: 100,
              height: 50,
              child: Text(name.isNotEmpty ? name : ""),
            ),
            RadioGroup(
              groupValue: secilenCinsiyet,
              onChanged: (Cinsiyet? secilmisCinsiyet) {
                setState(() {
                  secilenCinsiyet = secilmisCinsiyet!;
                });
              },
              child: Column(
                children: [
                  for (var item in Cinsiyet.values)
                    buildRadioGroupListTile(item.name, item),
                  Container(
                    width: 1000,
                    height: 50,
                    color: Colors.amber,
                    child: Text(
                      secilenCinsiyet.name == Cinsiyet.KADIN.name
                          ? "${secilenCinsiyet.name}'mısın?"
                          : secilenCinsiyet.name == Cinsiyet.ERKEK.name
                          ? "${secilenCinsiyet.name}'misin?"
                          : "${secilenCinsiyet.name}'musun?",
                    ),
                  ),
                ],
              ),
            ),
            for (var item in Renkler.values) buildCheckBoxListTile(item),

            Text(secilenRenkler.toString()),

            SwitchListTile(
              title: const Text("Öğrenci misiniz?"),
              value: _ogrenci,
              onChanged: (bool ogrenci) {
                _ogrenci = ogrenci;
                setState(() {});
              },
            ),
            TextButton(
              onPressed: () {
                var userInformation = UserInformation(
                  cinsiyet: secilenCinsiyet,
                  isim: _nameController.text,
                  ogrenci: _ogrenci,
                  renkler: secilenRenkler,
                );

                preferenceService3.verileriKaydet(userInformation);
              },
              child: Text("Kaydet"),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildRadioGroupListTile(String cinsiyetTitle, Cinsiyet cinsiyetValue) {
    return ListTile(
      title: Text(cinsiyetTitle),
      leading: Radio<Cinsiyet>(value: cinsiyetValue),
    );
  }

  Widget buildCheckBoxListTile(Renkler renk) {
    return CheckboxListTile(
      title: Text(renk.name),
      value: secilenRenkler.contains(renk.name.toString()),
      onChanged: (bool? deger) {
        if (deger == false) {
          secilenRenkler.remove(renk.name.toString());
        } else {
          secilenRenkler.add(renk.name.toString());
        }
        setState(() {});
      },
    );
  }

  void _verileriOku() async {
    var info = await preferenceService3.verileriOku();
    _nameController.text = info.isim;
    secilenCinsiyet = info.cinsiyet;
    secilenRenkler = info.renkler;
    _ogrenci = info.ogrenci;
    setState(() {});
  }
}
