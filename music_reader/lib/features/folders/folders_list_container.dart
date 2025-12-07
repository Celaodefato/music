import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:music_reader/core/models/folder.dart';
import 'package:music_reader/core/services/database_service.dart';
import 'package:music_reader/features/folders/folders_list_screen.dart';

class FoldersListContainer extends StatelessWidget {
  const FoldersListContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final foldersBox = Hive.box<Folder>(DatabaseService.foldersBoxName);
    return ValueListenableBuilder(
      valueListenable: foldersBox.listenable(),
      builder: (context, Box<Folder> box, _) {
        final folders = box.values.toList();
        return FoldersListScreen(
          folders: folders,
          onAddFolder: () => _showAddFolderDialog(context, box),
        );
      },
    );
  }

  void _showAddFolderDialog(BuildContext context, Box<Folder> box) {
    final nameController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Nova Pasta'),
          content: TextField(
            controller: nameController,
            decoration: const InputDecoration(hintText: 'Nome da pasta'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                if (nameController.text.isNotEmpty) {
                  final newFolder = Folder(name: nameController.text);
                  box.add(newFolder);
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Criar'),
            ),
          ],
        );
      },
    );
  }
}
