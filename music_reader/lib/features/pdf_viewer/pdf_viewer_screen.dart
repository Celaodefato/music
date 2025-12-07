import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

class PdfViewerScreen extends StatefulWidget {
  final File pdfFile;

  const PdfViewerScreen({super.key, required this.pdfFile});

  @override
  _PdfViewerScreenState createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  late PDFViewController _pdfViewController;
  int _currentPage = 0;
  int _totalPages = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          // Single tap to go to the next page
          if (_currentPage < _totalPages - 1) {
            _pdfViewController.setPage(_currentPage + 1);
          }
        },
        onDoubleTap: () {
          // Double tap to go to the previous page
          if (_currentPage > 0) {
            _pdfViewController.setPage(_currentPage - 1);
          }
        },
        child: PDFView(
          filePath: widget.pdfFile.path,
          onViewCreated: (PDFViewController pdfViewController) {
            _pdfViewController = pdfViewController;
          },
          onPageChanged: (int? page, int? total) {
            setState(() {
              _currentPage = page ?? 0;
              _totalPages = total ?? 0;
            });
          },
        ),
      ),
    );
  }
}
