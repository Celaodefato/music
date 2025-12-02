import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';
import '../score_viewer/score_viewer_screen.dart';

class ScoreListScreen extends StatefulWidget {
  const ScoreListScreen({super.key});

  @override
  _ScoreListScreenState createState() => _ScoreListScreenState();
}

class _ScoreListScreenState extends State<ScoreListScreen> {
  List<String> _pdfFiles = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPdfFiles();
  }

  Future<void> _loadPdfFiles() async {
    try {
      final manifestContent = await rootBundle.loadString('AssetManifest.json');
      final Map<String, dynamic> manifestMap = json.decode(manifestContent);
      final pdfPaths = manifestMap.keys
          .where((String key) => key.startsWith('assets/scores/'))
          .toList();
      setState(() {
        _pdfFiles = pdfPaths;
        _isLoading = false;
      });
    } catch (e) {
      // Handle error, especially in test environment
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Partituras'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _pdfFiles.isEmpty
              ? const Center(child: Text('Nenhuma partitura encontrada.'))
              : ListView.builder(
                  itemCount: _pdfFiles.length,
                  itemBuilder: (context, index) {
                    final pdfPath = _pdfFiles[index];
                    final fileName = pdfPath.split('/').last.replaceAll('.pdf', '').replaceAll('_', ' ');
                    return ListTile(
                      title: Text(fileName),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ScoreViewerScreen(pdfPath: pdfPath, title: fileName),
                          ),
                        );
                      },
                    );
                  },
                ),
    );
  }
}
