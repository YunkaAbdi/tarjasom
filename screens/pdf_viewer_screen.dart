import 'dart:io';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../utils/cache_manager.dart';

class PdfViewerScreen extends StatefulWidget {
  final String title;
  final String bookPath; // asset path (e.g. assets/books/book1.pdf)

  const PdfViewerScreen({
    super.key,
    required this.title,
    required this.bookPath,
  });

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
  int _currentPage = 1;
  File? _cachedFile;

  @override
  void initState() {
    super.initState();
    _loadLastRead();
    _loadPdf();
  }

  /// 📌 Load last read page
  Future<void> _loadLastRead() async {
    final prefs = await SharedPreferences.getInstance();
    final lastBookPath = prefs.getString("lastBookPath");
    final lastPage = prefs.getInt("lastPage") ?? 1;

    if (lastBookPath == widget.bookPath) {
      setState(() {
        _currentPage = lastPage;
      });
    }
  }

  /// 📌 Save last page
  Future<void> _saveLastRead(int page) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("lastBookTitle", widget.title);
    await prefs.setString("lastBookPath", widget.bookPath);
    await prefs.setInt("lastPage", page);
  }

  /// 📌 Load PDF from cache or assets
  Future<void> _loadPdf() async {
    final fileName = widget.bookPath.split('/').last;

    // Check cache
    File? cached = await AppCacheManager.getFile(fileName);
    if (cached != null && await cached.exists()) {
      setState(() {
        _cachedFile = cached;
      });
      return;
    }

    // If not cached → load from assets & save
    final bytes = await rootBundle.load(widget.bookPath);
    final buffer = bytes.buffer.asUint8List();
    final file = await AppCacheManager.saveFile(fileName, buffer);

    setState(() {
      _cachedFile = file;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_add, color: Colors.cyan),
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              final List<String> saved = prefs.getStringList("bookmarks") ?? [];
              saved.add("${widget.title}|${widget.bookPath}|$_currentPage");
              await prefs.setStringList("bookmarks", saved);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Bookmark saved!")),
              );
            },
          ),
        ],
      ),
      body: _cachedFile == null
          ? const Center(child: CircularProgressIndicator())
          : SfPdfViewer.file(
              _cachedFile!,
              key: _pdfViewerKey,
              initialPageNumber: _currentPage,
              onPageChanged: (details) {
                setState(() {
                  _currentPage = details.newPageNumber;
                });
                _saveLastRead(details.newPageNumber);
              },
            ),
    );
  }
}
