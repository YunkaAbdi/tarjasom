// FILE: lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'pdf_viewer_screen.dart';
import 'daabacaad_screen.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeTab(),
    const BookmarksTab(),
    const SearchTab(),
    const SettingsTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.cyan,
        unselectedItemColor: Colors.white70,
        backgroundColor: const Color(0xFF0A1A2F),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: "Bookmarks"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }
}


//////////////////////////
// 🏠 HOME TAB
//////////////////////////
class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  String? lastBookTitle;
  String? lastBookPath;
  int? lastPage;

  final List<Map<String, String>> books = const [
    {"title": "Ajruumi", "path": "assets/books/Ajruumi.pdf"},
    {"title": "Bayquuniyah", "path": "assets/books/Bayquuniyah.pdf"},
    {"title": "Caqiidatul-cawaam", "path": "assets/books/Caqiidatul_cawaam.pdf"},
    {"title": "Durarul-Bahiyyah", "path": "assets/books/Durarul_Bahiyyah.pdf"},
    {"title": "Duruusus Siiratin Nabawwiyyah", "path": "assets/books/Duruusus_Siiratin_Nabawwiyyah.pdf"},
    {"title": "Laysal-qariibu", "path": "assets/books/Laysal_qariibu.pdf"},
    {"title": "Majmuucu Salaasi Rasaaili Finnikaax", "path": "assets/books/Majmuucu_Salaasi_Rasaaili_Finnikaax.pdf"},
    {"title": "Bad_ul_aamaal", "path": "assets/books/Bad_ul_aamaal.pdf"},
    {"title": "Laamiyatu_ibnu_wardi", "path": "assets/books/Laamiyatu_ibnu_wardi.pdf"},
    {"title": "Magacyada Alle iyo waxyaalaha loo aqristo", "path": "assets/books/Magacyada_Alle_iyo_waxyaalaha_loo_aqristo.pdf"},
    {"title": "Muciinul_mucallimiin Koowaad", "path": "assets/books/Muciinul_mucallimiin1.pdf"},
    {"title": "Muciinul_mucallimiin Labaad", "path": "assets/books/Muciinul_mucallimiin2.pdf"},
    {"title": "Muciinul_mutacallimiin Koowaad", "path": "assets/books/Muciinul_mutacallimiin1.pdf"},
    {"title": "Muciinul_mutacallimiin Labaad", "path": "assets/books/Muciinul_mutacallimiin2.pdf"},
    {"title": "Xayaatul_islaam", "path": "assets/books/Xayaatul_islaam.pdf"},
    {"title": "Arbaciin", "path": "assets/books/Arbaciin.pdf"},
    {"title": "Asmaaul_Husnaa", "path": "assets/books/Asmaaul_Husnaa.pdf"},
    {"title": "Dahawiyah", "path": "assets/books/Dahawiyah.pdf"},
    {"title": "Safiinu_najah", "path": "assets/books/Safiinu_najah.pdf"},
    {"title": "Safiinu_Salah", "path": "assets/books/Safiinu_Salah.pdf"},
  ];

  @override
  void initState() {
    super.initState();
    _loadLastRead();
  }

  Future<void> _loadLastRead() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      lastBookTitle = prefs.getString("lastBookTitle");
      lastBookPath = prefs.getString("lastBookPath");
      lastPage = prefs.getInt("lastPage");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1A2F),
      appBar: AppBar(
        title: const Text("Kitaabo"),
        backgroundColor: const Color(0xFF0A1A2F),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Text(
              "Continue Reading",
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            if (lastBookTitle != null && lastBookPath != null)
              Card(
                color: const Color(0xFF13293D),
                child: ListTile(
                  title: Text(lastBookTitle!, style: const TextStyle(color: Colors.white)),
                  subtitle: Text("Page $lastPage", style: const TextStyle(color: Colors.white70)),
                  trailing: const Icon(Icons.arrow_forward_ios, color: Colors.cyan),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PdfViewerScreen(
                          title: lastBookTitle!,
                          bookPath: lastBookPath!,
                        ),
                      ),
                    );
                  },
                ),
              )
            else
              const Text("No recent book found",
                  style: TextStyle(color: Colors.white70, fontSize: 16)),

            const SizedBox(height: 20),
            const Text(
              "Kitaabada Turjuman (20)",
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            ...books.map((book) {
              return Card(
                color: const Color(0xFF13293D),
                child: ListTile(
                  leading: const Icon(Icons.menu_book, color: Colors.cyan),
                  title: Text(book["title"]!, style: const TextStyle(color: Colors.white)),
                  trailing: const Icon(Icons.arrow_forward_ios, color: Colors.cyan),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PdfViewerScreen(
                          title: book["title"]!,
                          bookPath: book["path"]!,
                        ),
                      ),
                    ).then((_) => _loadLastRead());
                  },
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}




//////////////////////////
// 🔖 BOOKMARKS TAB
//////////////////////////
class BookmarksTab extends StatefulWidget {
  const BookmarksTab({super.key});

  @override
  State<BookmarksTab> createState() => _BookmarksTabState();
}

class _BookmarksTabState extends State<BookmarksTab> {
  List<Map<String, dynamic>> bookmarks = [];

  @override
  void initState() {
    super.initState();
    _loadBookmarks();
  }

  Future<void> _loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList("bookmarks") ?? [];

    setState(() {
      bookmarks = saved.map((item) {
        final parts = item.split("|");
        return {
          "title": parts[0],
          "path": parts[1],
          "page": int.parse(parts[2]),
        };
      }).toList();
    });
  }

  Future<void> _removeBookmark(int index) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      bookmarks.removeAt(index);
    });
    final List<String> toSave = bookmarks
        .map((b) => "${b['title']}|${b['path']}|${b['page']}")
        .toList();
    await prefs.setStringList("bookmarks", toSave);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1A2F),
      appBar: AppBar(
        title: const Text("Bookmarks"),
        backgroundColor: const Color(0xFF0A1A2F),
      ),
      body: bookmarks.isEmpty
          ? const Center(
              child: Text("No bookmarks yet",
                  style: TextStyle(color: Colors.white70, fontSize: 26)),
            )
          : ListView.builder(
              itemCount: bookmarks.length,
              itemBuilder: (context, index) {
                final bookmark = bookmarks[index];
                return Card(
                  color: const Color(0xFF13293D),
                  child: ListTile(
                    title: Text(bookmark["title"],
                        style: const TextStyle(color: Colors.white)),
                    subtitle: Text("Page ${bookmark["page"]}",
                        style: const TextStyle(color: Colors.white70)),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _removeBookmark(index),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PdfViewerScreen(
                            title: bookmark["title"],
                            bookPath: bookmark["path"],
                          //  initialPage: bookmark["page"],
                          ),
                        ),
                      ).then((_) => _loadBookmarks());
                    },
                  ),
                );
              },
            ),
    );
  }
}

//////////////////////////
// 🔎 SEARCH TAB
//////////////////////////
class SearchTab extends StatefulWidget {
  const SearchTab({super.key});

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  final TextEditingController _searchController = TextEditingController();
  String query = "";

  final List<Map<String, String>> books = const [
    {"title": "Ajruumi", "path": "assets/books/Ajruumi.pdf"},
    {"title": "Bayquuniyah", "path": "assets/books/Bayquuniyah.pdf"},
    {"title": "Caqiidatul-cawaam", "path": "assets/books/Caqiidatul-cawaam.pdf"},
    {"title": "Durarul-Bahiyyah", "path": "assets/books/Durarul-Bahiyyah.pdf"},
    {"title": "Duruusus Siiratin Nabawwiyyah", "path": "assets/books/Duruusus-Siiratin-Nabawwiyyah.pdf"},
    {"title": "Laysal-qariibu", "path": "assets/books/Laysal-qariibu.pdf"},
    {"title": "Majmuucu Salaasi Rasaaili Finnikaax", "path": "assets/books/Majmuucu-Salaasi-Rasaaili-Finnikaax.pdf"},
    {"title": "Bad_ul_aamaal", "path": "assets/books/Bad_ul_aamaal.pdf"},
    {"title": "Laamiyatu_ibnu_wardi", "path": "assets/books/Laamiyatu_ibnu_wardi.pdf"},
    {"title": "Magacyada Alle iyo waxyaalaha loo aqristo", "path": "assets/books/Magacyada_Alle_iyo_waxyaalaha_loo_aqristo.pdf"},
    {"title": "Muciinul_mucallimiin koowaad", "path": "assets/books/Muciinul_mucallimiin1.pdf"},
    {"title": "Muciinul_mucallimiin labaad", "path": "assets/books/Muciinul_mucallimiin2.pdf"},
    {"title": "Muciinul_mutacallimiin koowaad", "path": "assets/books/Muciinul_mutacallimiin1.pdf"},
    {"title": "Muciinul_mutacallimiin labaad", "path": "assets/books/Muciinul_mutacallimiin2.pdf"},
    {"title": "Xayaatul_islaam", "path": "assets/books/Xayaatul_islaam.pdf"},
    {"title": "Arbaciin", "path": "assets/books/Arbaciin.pdf"},
    {"title": "Asmaaul_Husnaa", "path": "assets/books/Asmaaul_Husnaa.pdf"},
    {"title": "Dahawiyah", "path": "assets/books/Dahawiyah.pdf"},
    {"title": "Safiinu_najah", "path": "assets/books/Safiinu_najah.pdf"},
    {"title": "Safiinu_Salah", "path": "assets/books/Safiinu_Salah.pdf"},
  ];

  @override
  Widget build(BuildContext context) {
    final filteredBooks = books.where((book) {
      final title = book["title"]!.toLowerCase();
      return title.contains(query.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0A1A2F),
      appBar: AppBar(
        title: const Text("Search"),
        backgroundColor: const Color(0xFF0A1A2F),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Search books...",
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon: const Icon(Icons.search, color: Colors.cyan),
                filled: true,
                fillColor: const Color(0xFF13293D),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
            ),
            const SizedBox(height: 20),
            Expanded(
              child: filteredBooks.isEmpty
                  ? const Center(
                      child: Text("No books found",
                          style: TextStyle(color: Colors.white70, fontSize: 26)))
                  : ListView.builder(
                      itemCount: filteredBooks.length,
                      itemBuilder: (context, index) {
                        final book = filteredBooks[index];
                        return Card(
                          color: const Color(0xFF13293D),
                          child: ListTile(
                            leading: const Icon(Icons.menu_book, color: Colors.cyan),
                            title: Text(book["title"]!,
                                style: const TextStyle(color: Colors.white)),
                            trailing: const Icon(Icons.arrow_forward_ios,
                                color: Colors.cyan),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => PdfViewerScreen(
                                    title: book["title"]!,
                                    bookPath: book["path"]!,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}


//////////////////////////
// ⚙️ SETTINGS TAB (FINAL)
//////////////////////////


class SettingsTab extends StatefulWidget {
  const SettingsTab({super.key});

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  bool _notifications = false;
  String? _userName;
  String? _userEmail;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _notifications = prefs.getBool("notifications") ?? false;
      _userName = prefs.getString("user_name");
      _userEmail = prefs.getString("user_email");
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("notifications", _notifications);
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("user_name");
    await prefs.remove("user_email");
    await prefs.remove("user_password");

    if (mounted) {
      Navigator.pushReplacementNamed(context, "/login");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1A2F),
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: const Color(0xFF0A1A2F),
      ),
      body: ListView(
        children: [
//////////////////////////
// 👤 ACCOUNT SECTION
//////////////////////////
const Padding(
  padding: EdgeInsets.all(16.0),
  child: Text(
    "Account",
    style: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
  ),
),
Card(
  margin: const EdgeInsets.symmetric(horizontal: 16),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
  child: ListTile(
    leading: const CircleAvatar(
      backgroundColor: Colors.cyan,
      child: Icon(Icons.person, color: Colors.white),
    ),
    title: Text(_userName ?? "Guest User"),
    subtitle: Text(_userEmail ?? "Not logged in"),

    // 👉 Logout button dhanka midig
    trailing: _userEmail != null
        ? ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: _logout,
            icon: const Icon(Icons.logout, size: 18, color: Colors.white),
            label: const Text(
              "Logout",
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
          )
        : null,
  ),
),
const Divider(color: Colors.white24),

          //////////////////////////
// 📩 DAILY NOTIFICATIONS
//////////////////////////
SwitchListTile(
  value: _notifications,
  onChanged: (val) async {
    setState(() {
      _notifications = val;
    });
    _saveSettings();

    /*if (val) {
      // ✅ Start notifications (2 saacba mar)
      await NotificationService.scheduleEveryTwoHours();
    } else {
      // ❌ Stop notifications
      await NotificationService.cancelAll();
    }*/
  },
  title: const Text(
    "Daily Notifications (2 saacba mar)",
    style: TextStyle(color: Colors.white),
  ),
),
const Divider(color: Colors.white24),

//////////////////////////
// 📚 DALBO KUTUB (NORMAL BUTTON with text inside)
//////////////////////////
Padding(
  padding: const EdgeInsets.all(16.0),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        "Daabacaad",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      const SizedBox(height: 10),
      const Text(
        "Haddii aad u baahan tahay kutubadan ayagoo daabacan fadlan ku dhufo button-kaan:",
        style: TextStyle(color: Colors.white70),
      ),
      const SizedBox(height: 20),

      // 👉 Button leh qoraal gudaha ah sida Login
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.cyan,
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const DaabacaadScreen()),
          );
        },
        child: const Text(
          "Dalbo",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    ],
  ),
),


          //////////////////////////
          // ℹ️ ABOUT
          //////////////////////////
          ListTile(
            title: const Text(
              "About Us",
              style: TextStyle(color: Colors.white),
            ),
            subtitle: const Text(
              "Tarjasom App v1.0.0\nCreated for reading religious books.",
              style: TextStyle(color: Colors.white70),
            ),
            leading: const Icon(Icons.info, color: Colors.cyan),
          ),
        ],
      ),
    );
  }
}


