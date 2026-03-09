import 'package:flutter/material.dart';
import 'package:flutter_storage/shared_preferences_kullanimi.dart';



void main() {
  WidgetsFlutterBinding
      .ensureInitialized; // Ana sayfanın yüklenmesi future yapıları nedeniyle gecikecekse hata vermeyi engeller.
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      home: Scaffold(
        appBar: AppBar(title: const Text('Material App Bar')),
        body: AnaSayfa(),
      ),
    );
  }
}

class AnaSayfa extends StatelessWidget {
  const AnaSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => SharedPreferencesKullanimi(),
            ),
          );
        },
        child: Text("Preferences Sayfası"),
      ),
    );
  }
}
