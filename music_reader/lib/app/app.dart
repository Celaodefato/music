import 'package:flutter/material.dart';
import 'package:music_reader/features/folders/folders_list_container.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Music Reader',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const FoldersListContainer(),
    );
  }
}
