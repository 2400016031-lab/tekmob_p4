import 'package:flutter/material.dart';
import '../main.dart';

class DetailPage extends StatelessWidget {
  final TempatWisata wisata;

  const DetailPage({super.key, required this.wisata});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
        title: Text(wisata.nama, style: const TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: kPrimaryLight,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: kPrimary.withOpacity(0.3), width: 2),
                ),
                child: Icon(wisata.icon, color: kPrimary, size: 50),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                wisata.nama,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: kTextDark),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, color: Color(0xFFFFCC02), size: 18),
                  const SizedBox(width: 4),
                  Text(
                    wisata.rating.toString(),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: kPrimaryLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      wisata.kategori,
                      style: const TextStyle(color: kPrimary, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                const Icon(Icons.location_on, color: kPrimary, size: 18),
                const SizedBox(width: 6),
                Text(wisata.lokasi, style: const TextStyle(color: kTextGrey, fontSize: 14)),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Tentang Tempat Ini',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: kTextDark),
            ),
            const SizedBox(height: 8),
            Text(
              wisata.deskripsi,
              style: const TextStyle(fontSize: 14, color: kTextGrey, height: 1.6),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.favorite_outline),
                label: const Text('Simpan ke Favorit'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: kPrimary,
                  side: const BorderSide(color: kPrimary),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}