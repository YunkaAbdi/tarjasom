import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  // -------------------------------
  // 📘 LAST READING
  // -------------------------------
  static const String _lastBookKey = "last_book";
  static const String _lastPageKey = "last_page";

  static Future<void> saveLastReading(String bookPath, int page) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastBookKey, bookPath);
    await prefs.setInt(_lastPageKey, page);
  }

  static Future<String?> getLastBook() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_lastBookKey);
  }

  static Future<int?> getLastPage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_lastPageKey);
  }

  // -------------------------------
  // 🔖 BOOKMARKS
  // -------------------------------
  static const String _bookmarksKey = "bookmarks";

  static Future<void> addBookmark(String bookPath, int page) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> bookmarks = prefs.getStringList(_bookmarksKey) ?? [];

    Map<String, dynamic> bookmark = {"book": bookPath, "page": page};
    bookmarks.add(jsonEncode(bookmark));

    await prefs.setStringList(_bookmarksKey, bookmarks);
  }

  static Future<List<Map<String, dynamic>>> getBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> bookmarks = prefs.getStringList(_bookmarksKey) ?? [];

    return bookmarks
        .map((item) => jsonDecode(item) as Map<String, dynamic>)
        .toList();
  }

  static Future<void> removeBookmark(int index) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> bookmarks = prefs.getStringList(_bookmarksKey) ?? [];
    if (index < bookmarks.length) {
      bookmarks.removeAt(index);
      await prefs.setStringList(_bookmarksKey, bookmarks);
    }
  }

  // -------------------------------
  // 👤 USER INFO
  // -------------------------------
  static const String _userNameKey = "user_name";
  static const String _userEmailKey = "user_email";
  static const String _userPasswordKey = "user_password";

  static Future<void> saveUser(
      String name, String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userNameKey, name);
    await prefs.setString(_userEmailKey, email);
    await prefs.setString(_userPasswordKey, password);
  }

  static Future<Map<String, String?>> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      "name": prefs.getString(_userNameKey),
      "email": prefs.getString(_userEmailKey),
      "password": prefs.getString(_userPasswordKey),
    };
  }

  static Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userNameKey);
    await prefs.remove(_userEmailKey);
    await prefs.remove(_userPasswordKey);
  }

  // -------------------------------
  // ⚙️ SETTINGS
  // -------------------------------
  static const String _darkModeKey = "darkMode";
  static const String _fontSizeKey = "fontSize";
  static const String _languageKey = "language";
  static const String _notificationsKey = "notifications";

  static Future<void> saveSettings(
      {required bool darkMode,
      required double fontSize,
      required String language,
      required bool notifications}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, darkMode);
    await prefs.setDouble(_fontSizeKey, fontSize);
    await prefs.setString(_languageKey, language);
    await prefs.setBool(_notificationsKey, notifications);
  }

  static Future<Map<String, dynamic>> getSettings() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      "darkMode": prefs.getBool(_darkModeKey) ?? true,
      "fontSize": prefs.getDouble(_fontSizeKey) ?? 16.0,
      "language": prefs.getString(_languageKey) ?? "Somali",
      "notifications": prefs.getBool(_notificationsKey) ?? false,
    };
  }
}
