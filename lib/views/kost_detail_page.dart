import 'package:flutter/material.dart';
import 'package:kost_hunter/models/dashboard.dart';
import 'package:kost_hunter/models/komen_user.dart';

class KostDetailPage extends StatefulWidget {
  final Kost kost;

  const KostDetailPage({super.key, required this.kost});

  @override
  State<KostDetailPage> createState() => _KostDetailPageState();
}

class _KostDetailPageState extends State<KostDetailPage> {
  final TextEditingController _komenController = TextEditingController();

  final List<KomenUser> _komenList = [
    KomenUser(
        username: "Dina",
        content: "Kostnya bersih dan nyaman banget!",
        date: "1 Oktober 2025"),
    KomenUser(
        username: "Rafi",
        content: "Dekat kampus, cocok buat anak kuliah.",
        date: "2 Oktober 2025"),
  ];

  void _tambahKomen() {
    if (_komenController.text.trim().isEmpty) return;

    setState(() {
      _komenList.add(
        KomenUser(
          username: "Kamu",
          content: _komenController.text.trim(),
          date:
              "${DateTime.now().day} ${_namaBulan(DateTime.now().month)} ${DateTime.now().year}",
        ),
      );
      _komenController.clear();
    });
  }

  void _hapusKomen(int index) {
    setState(() {
      _komenList.removeAt(index);
    });
  }

  String _namaBulan(int month) {
    const bulan = [
      "Januari",
      "Februari",
      "Maret",
      "April",
      "Mei",
      "Juni",
      "Juli",
      "Agustus",
      "September",
      "Oktober",
      "November",
      "Desember"
    ];
    return bulan[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFE1D1),
      appBar: AppBar(
        backgroundColor: const Color(0xFF331D2C),
        title: Text(widget.kost.title,
            style: const TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(widget.kost.imageUrl,
                  height: 200, width: double.infinity, fit: BoxFit.cover),
            ),
            const SizedBox(height: 16),
            Text(widget.kost.title,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(widget.kost.location,
                style: const TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 8),
            Text(widget.kost.price,
                style: const TextStyle(
                    fontSize: 18,
                    color: Colors.brown,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            const Text("Fasilitas:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            const Text(
                "• Wi-Fi\n• Dapur Bersama\n• Kamar Mandi Dalam\n• Parkiran Luas"),
            const SizedBox(height: 24),
            const Text("Komentar:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            if (_komenList.isEmpty)
              const Text("Belum ada komentar.",
                  style: TextStyle(color: Colors.grey)),
            ..._komenList.asMap().entries.map((entry) {
              final index = entry.key;
              final komen = entry.value;
              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  title: Text(komen.username,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(komen.content),
                      const SizedBox(height: 4),
                      Text(komen.date,
                          style: const TextStyle(
                              fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _hapusKomen(index),
                  ),
                ),
              );
            }).toList(),
            const SizedBox(height: 20),
            TextField(
              controller: _komenController,
              decoration: InputDecoration(
                hintText: "Tulis komentar...",
                filled: true,
                fillColor: Colors.white,
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.send, color: Colors.brown),
                  onPressed: _tambahKomen,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
