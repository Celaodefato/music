import 'package:flutter/material.dart';
import 'package:music_reader/core/models/folder.dart';
import 'package:music_reader/features/folders/folder_detail_screen.dart';

class FoldersListScreen extends StatelessWidget {
  final List<Folder> folders;
  final VoidCallback onAddFolder;

  const FoldersListScreen({
    super.key,
    required this.folders,
    required this.onAddFolder,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pastas'),
      ),
      body: folders.isEmpty
          ? const Center(
              child: Text('Nenhuma pasta encontrada.'),
            )
          : ListView.builder(
              itemCount: folders.length,
              itemBuilder: (context, index) {
                final folder = folders[index];
                return ListTile(
                  title: Text(folder.name),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            FolderDetailScreen(folder: folder),
                      ),
                    );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: onAddFolder,
        child: const Icon(Icons.add),
      ),
    );
  }
}
