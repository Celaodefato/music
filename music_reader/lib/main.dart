import 'package.flutter/material.dart';
import 'package:music_reader/app/app.dart';
import 'package:music_reader/core/services/database_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dbService = DatabaseService();
  await dbService.init();
  runApp(const MyApp());
}
