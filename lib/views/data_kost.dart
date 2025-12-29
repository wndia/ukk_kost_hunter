import 'package:flutter/material.dart';
import 'package:kost_hunter/views/kost_card.dart';
import 'package:kost_hunter/models/dashboard.dart';

class KostPage extends StatefulWidget {
  const KostPage({super.key});

  @override
  State<KostPage> createState() => _KostPageState();
}

class _KostPageState extends State<KostPage> {
  String selectedGender = "Semua";

  final List<Kost> kostList = [
    Kost(
      imageUrl: "https://asset.morefurniture.id/NEWS/10-Desain-Kamar-Aesthetic-Minimalis-yang-Bikin-Betah.webp",
      title: "Kost Putri Mawar",
      price: "Rp 800.000 / bulan",
      location: "Jl. Melati No. 5, Malang",
      gender: "Putri",
    ),
    Kost(
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAGe8PmR7A9fTwcTuSfwh-6CR_at7SoDMdrQ&s",
      title: "Kost Putra Melati",
      price: "Rp 1.000.000 / bulan",
      location: "Jl. Kenanga No. 12, Malang",
      gender: "Putra",
    ),
    Kost(
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKw-k9HCYv4o2U4XzikkjId6lKyO4d2V3kCQ8kacyYKtZfHkECHRooiLx1wv81BY9FoOw&usqp=CAU",
      title: "Kost Sakura Exclusive",
      price: "Rp 1.500.000 / bulan",
      location: "Jl. Sakura Indah No. 3, Malang",
      gender: "Campur",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    List<Kost> filteredList = selectedGender == "Semua"
        ? kostList
        : kostList.where((k) => k.gender == selectedGender).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFEFE1D1),
      appBar: AppBar(
        backgroundColor: const Color(0xFF331D2C),
        title: const Text(
          "Daftar Kost",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: 200,
                child: DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "Filter gender",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  value: selectedGender,
                  items: ["Semua", "Putra", "Putri", "Campur"]
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedGender = value!;
                    });
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredList.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: KostCard(kost: filteredList[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
