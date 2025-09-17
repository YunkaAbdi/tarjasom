import 'dart:io';
import 'package:path_provider/path_provider.dart';

class AppCacheManager {
  static const int maxCacheSize = 100 * 1024 * 1024; // 100 MB

  /// 📌 Hel folder cache
  static Future<Directory> _getCacheDir() async {
    final dir = await getTemporaryDirectory();
    final cacheDir = Directory('${dir.path}/pdf_cache');
    if (!await cacheDir.exists()) {
      await cacheDir.create(recursive: true);
    }
    return cacheDir;
  }

  /// 📌 Kaydi file (PDF)
  static Future<File> saveFile(String fileName, List<int> bytes) async {
    final dir = await _getCacheDir();
    final file = File('${dir.path}/$fileName');
    await file.writeAsBytes(bytes, flush: true);
    await _cleanup(); // ✅ kadib markuu kaydiyo wuxuu sameeyaa cleanup
    return file;
  }

  /// 📌 Soo hel file haddii uu cache ku jiro
  static Future<File?> getFile(String fileName) async {
    final dir = await _getCacheDir();
    final file = File('${dir.path}/$fileName');
    if (await file.exists()) {
      return file;
    }
    return null;
  }

  /// 📌 Cleanup – tirtir file-adii hore marka uu buuxsamo
  static Future<void> _cleanup() async {
    final dir = await _getCacheDir();
    final files = dir.listSync();

    // Xisaabi size total
    int totalSize = 0;
    final fileInfo = <FileSystemEntity, int>{};
    for (var f in files) {
      if (f is File) {
        final size = await f.length();
        fileInfo[f] = size;
        totalSize += size;
      }
    }

    // Haddii uu ka bato maxCacheSize → tir kuwii hore
    if (totalSize > maxCacheSize) {
      final sortedFiles = fileInfo.keys.toList()
        ..sort((a, b) =>
            (a.statSync().modified).compareTo(b.statSync().modified));

      for (var f in sortedFiles) {
        final size = fileInfo[f]!;
        await f.delete();
        totalSize -= size;
        if (totalSize <= maxCacheSize) break;
      }
    }
  }

  /// 📌 Clear dhammaan cache (ikhtiyaar ah)
  static Future<void> clearAll() async {
    final dir = await _getCacheDir();
    if (await dir.exists()) {
      await dir.delete(recursive: true);
    }
  }
}
