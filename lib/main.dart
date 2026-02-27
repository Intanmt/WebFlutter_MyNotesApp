import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/notes_model.dart';
import 'pages/notes_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Hive untuk Flutter
  await Hive.initFlutter();

  // Registrasi adapter model NotesModel
  Hive.registerAdapter(NotesModelAdapter());

  // Membuka box Hive untuk menyimpan NotesModel
  await Hive.openBox<NotesModel>('NotesBox');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Notes App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightBlue),
        useMaterial3: true,
      ),
      home: const NotesPage(),
    );
  }
}
