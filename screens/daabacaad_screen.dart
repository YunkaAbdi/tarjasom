import 'package:flutter/material.dart';

class DaabacaadScreen extends StatefulWidget {
  const DaabacaadScreen({super.key});

  @override
  State<DaabacaadScreen> createState() => _DaabacaadScreenState();
}

class _DaabacaadScreenState extends State<DaabacaadScreen> {
  String? _selectedCity;
  String? _selectedPrinter;

  final Map<String, List<Map<String, String>>> printersByCity = {
    "Muqdisho": [
      {"name": "Banadir Sign", "phone": "+252 61 7656074"},
      {"name": "Hamar Printer", "phone": "+252 61 2222222"},
    ],
    "Dhuuso Mareeb": [
      {"name": "Signjet Printer", "phone": "+252 61 3333333"},
      {"name": "Galgaduud Print Hub", "phone": "+252 61 4444444"},
    ],
    "Hargaysa": [
      {"name": "Daacad Printer", "phone": "+252 63 5555555"},
      {"name": "Sahal Print", "phone": "+252 63 6666666"},
    ],
  };

  String? _selectedPhone;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1A2F),
      appBar: AppBar(
        title: const Text("Dalbo Daabacaad"),
        backgroundColor: const Color(0xFF0A1A2F),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///////////////////////
            // 1️⃣ Magaalo Dropdown
            ///////////////////////
            const Text("Dooro Magaalo:",
                style: TextStyle(color: Colors.white, fontSize: 16)),
            const SizedBox(height: 8),
            DropdownButton<String>(
              dropdownColor: const Color(0xFF13293D),
              isExpanded: true,
              hint: const Text("Dooro Magaalo",
                  style: TextStyle(color: Colors.white70)),
              value: _selectedCity,
              items: printersByCity.keys.map((city) {
                return DropdownMenuItem(
                  value: city,
                  child: Text(city, style: const TextStyle(color: Colors.white)),
                );
              }).toList(),
              onChanged: (val) {
                setState(() {
                  _selectedCity = val;
                  _selectedPrinter = null;
                  _selectedPhone = null;
                });
              },
            ),
            const SizedBox(height: 20),

            ///////////////////////
            // 2️⃣ Printer Dropdown
            ///////////////////////
            if (_selectedCity != null) ...[
              const Text("Dooro Printer:",
                  style: TextStyle(color: Colors.white, fontSize: 16)),
              const SizedBox(height: 8),
              DropdownButton<String>(
                dropdownColor: const Color(0xFF13293D),
                isExpanded: true,
                hint: const Text("Dooro Printer",
                    style: TextStyle(color: Colors.white70)),
                value: _selectedPrinter,
                items: printersByCity[_selectedCity]!.map((printer) {
                  return DropdownMenuItem(
                    value: printer["name"],
                    child: Text(printer["name"]!,
                        style: const TextStyle(color: Colors.white)),
                  );
                }).toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedPrinter = val;
                    _selectedPhone = printersByCity[_selectedCity]!
                        .firstWhere((p) => p["name"] == val)["phone"];
                  });
                },
              ),
            ],
            const SizedBox(height: 20),

            ///////////////////////
            // 3️⃣ Phone Number
            ///////////////////////
            if (_selectedPhone != null) ...[
              Text("Tel: $_selectedPhone",
                  style: const TextStyle(
                      color: Colors.cyan,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.print),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyan,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 12),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Dalabkaaga waxaa loo gudbin doonaa $_selectedPrinter ($_selectedCity)",
                        ),
                      ),
                    );
                  },
                  label: const Text("Dalbo"),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
