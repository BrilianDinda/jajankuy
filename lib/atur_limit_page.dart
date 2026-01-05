import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AturLimitPage extends StatefulWidget {
  const AturLimitPage({super.key});

  @override
  State<AturLimitPage> createState() => _AturLimitPageState();
}

class _AturLimitPageState extends State<AturLimitPage> {
  final TextEditingController limitController = TextEditingController();

  Future<void> simpanLimit() async {
    final limit = limitController.text.trim();

    if (limit.isEmpty) return;

    // Simpan notifikasi ke SharedPreferences
    await saveNotification("Limit harian diubah menjadi Rp $limit");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Limit berhasil disimpan")),
    );

    Navigator.pop(context);
  }

  Future<void> saveNotification(String message) async {
    final prefs = await SharedPreferences.getInstance();

    final List<String> existingNotifs =
        prefs.getStringList("notifikasi") ?? [];

    final now = DateTime.now();
    final formatted =
        "$message (${now.day}/${now.month} - ${now.hour}:${now.minute.toString().padLeft(2, '0')})";

    existingNotifs.insert(0, formatted);

    await prefs.setStringList("notifikasi", existingNotifs);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Atur Limit")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: limitController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Masukkan limit baru",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: simpanLimit,
              child: const Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}
