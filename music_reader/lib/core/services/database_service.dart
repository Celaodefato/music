import 'package:hive_flutter/hive_flutter.dart';
import 'package:music_reader/core/models/folder.dart';

class DatabaseService {
  static const String foldersBoxName = 'folders';

  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(FolderAdapter());
    await Hive.openBox<Folder>(foldersBoxName);
  }

  Box<Folder> getFoldersBox() {
    return Hive.box<Folder>(foldersBoxName);
  }

  Future<void> addFolder(Folder folder) async {
    final box = getFoldersBox();
    await box.add(folder);
  }
}
