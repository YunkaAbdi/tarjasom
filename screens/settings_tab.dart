//////////////////////////
// ⚙️ SETTINGS TAB (FINAL)
//////////////////////////
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'daabacaad_screen.dart';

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
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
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
              trailing: _userEmail != null
                  ? IconButton(
                      icon: const Icon(Icons.logout, color: Colors.red),
                      onPressed: _logout,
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
            onChanged: (val) {
              setState(() {
                _notifications = val;
              });
              _saveSettings();
            },
            title: const Text(
              "Daily Notifications",
              style: TextStyle(color: Colors.white),
            ),
          ),
          const Divider(color: Colors.white24),

          //////////////////////////
          // 📚 DALBO KUTUB
          //////////////////////////
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Daabacaad",
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Haddii aad u baahan tahay kutubadan ayagoo daabacan fadlan ku dhufo button-kaan:",
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyan,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const DaabacaadScreen()),
                    );
                  },
                  child: const Text("Dalbo"),
                ),
              ],
            ),
          ),
          const Divider(color: Colors.white24),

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
