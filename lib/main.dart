import 'package:flutter/material.dart';
import 'screens/image_picker_screen.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Hive'i başlat
  await Hive.initFlutter();

  // "images" adlı box'u aç
  await Hive.openBox<List>('images'); // List tipinde olacak

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Image Picker App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const ImagePickerScreen(),
    );
  }
}
