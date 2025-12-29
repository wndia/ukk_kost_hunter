import 'package:flutter/material.dart';
import 'package:kost_hunter/models/dashboard.dart';
import 'package:kost_hunter/views/kost_detail_page.dart';

class KostCard extends StatelessWidget {
  final Kost kost;

  const KostCard({super.key, required this.kost});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => KostDetailPage(kost: kost),
          ),
        );
      },
      child: Card(
        color: const Color(0xFF3F2E3E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 5,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.network(kost.imageUrl,
                  width: double.infinity, height: 180, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(kost.title,
                      style: const TextStyle(
                          color: Color(0xFFEFE1D1),
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(kost.price,
                      style: const TextStyle(
                          color: Color(0xFFA78295), fontSize: 16)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.location_on,
                          color: Color(0xFFA78295), size: 18),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          kost.location,
                          style: const TextStyle(
                              color: Color(0xFFEFE1D1), fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
