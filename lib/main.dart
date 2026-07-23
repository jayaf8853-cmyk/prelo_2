import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/item_model.dart';
import 'views/main_wrapper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  
  await Hive.initFlutter();
  Hive.registerAdapter(ItemModelAdapter()); 
 
  await Hive.openBox<ItemModel>('items_box');

  runApp(const PreloApp());
}

class PreloApp extends StatelessWidget {
  const PreloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Prelo',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFAF8F5), 
        fontFamily: 'Inter',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF638C6F), 
          primary: const Color(0xFF638C6F),
        ),
      ),
      home: const MainWrapper(),
    );
  }
}