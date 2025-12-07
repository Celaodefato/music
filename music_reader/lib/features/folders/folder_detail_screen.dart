import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:music_reader/core/models/folder.dart';
import 'package:music_reader/features/pdf_viewer/pdf_viewer_screen.dart';
import 'package:path/path.dart' as p;

class FolderDetailScreen extends StatefulWidget {
  final Folder folder;

  const FolderDetailScreen({super.key, required this.folder});

  @override
  _FolderDetailScreenState createState() => _FolderDetailScreenState();
}

class _FolderDetailScreenState extends State<FolderDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.folder.name),
      ),
      body: ListView.builder(
        itemCount: widget.folder.scorePaths.length,
        itemBuilder: (context, index) {
          final scorePath = widget.folder.scorePaths[index];
          final fileName = p.basename(scorePath);
          return ListTile(
            title: Text(fileName),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PdfViewerScreen(
                    pdfFile: File(scorePath),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addPdf,
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _addPdf() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      final file = File(result.files.single.path!);
      final appDir = await getApplicationDocumentsDirectory();
      final newPath = p.join(appDir.path, p.basename(file.path));
      final newFile = await file.copy(newPath);

      setState(() {
        widget.folder.scorePaths.add(newFile.path);
        widget.folder.save();
      });
    }
  }
}
