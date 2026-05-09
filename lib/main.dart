import 'package:flutter/material.dart';
import 'pages/detail_page.dart';
import 'pages/tips_page.dart';
import 'pages/form_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wisata Jogja',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E2A4A)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const MainPage(),
    );
  }
}

// === WARNA TEMA "TAMAN AJAIB" ===
const kPrimary      = Color(0xFF1E2A4A); // Navy Dark
const kSecondary    = Color(0xFF6B7F6B); // Sage Green
const kPrimaryLight = Color(0xFFE8F0E8); // Mint Light (latar chip/ikon)
const kBackground   = Color(0xFFF5F7F5); // Putih kehijauan lembut
const kTextDark     = Color(0xFF1C1C1E); // Hitam gelap
const kTextGrey     = Color(0xFF9E9E9E); // Abu-abu

class TempatWisata {
  final String nama;
  final String kategori;
  final String deskripsi;
  final String lokasi;
  final IconData icon;
  final double rating;

  const TempatWisata({
    required this.nama,
    required this.kategori,
    required this.deskripsi,
    required this.lokasi,
    required this.icon,
    required this.rating,
  });
}

const List<TempatWisata> daftarWisata = [
  TempatWisata(
    nama: 'Candi Borobudur',
    kategori: 'Budaya',
    deskripsi: 'Candi Buddha terbesar di dunia, warisan budaya UNESCO yang memukau sejak abad ke-9.',
    lokasi: 'Magelang, Jawa Tengah',
    icon: Icons.account_balance,
    rating: 4.9,
  ),
  TempatWisata(
    nama: 'Keraton Yogyakarta',
    kategori: 'Sejarah',
    deskripsi: 'Istana resmi Kesultanan Yogyakarta, pusat kebudayaan Jawa yang masih aktif.',
    lokasi: 'Kota Yogyakarta',
    icon: Icons.castle,
    rating: 4.7,
  ),
  TempatWisata(
    nama: 'Pantai Parangtritis',
    kategori: 'Alam',
    deskripsi: 'Pantai ikonik Yogyakarta dengan ombak besar dan pemandangan sunset memesona.',
    lokasi: 'Bantul, Yogyakarta',
    icon: Icons.waves,
    rating: 4.5,
  ),
  TempatWisata(
    nama: 'Gunung Merapi',
    kategori: 'Petualangan',
    deskripsi: 'Gunung berapi paling aktif di Indonesia. Populer untuk jeep lava tour.',
    lokasi: 'Sleman, Yogyakarta',
    icon: Icons.terrain,
    rating: 4.8,
  ),
  TempatWisata(
    nama: 'Malioboro',
    kategori: 'Kuliner',
    deskripsi: 'Jalan legendaris pusat oleh-oleh, batik, dan kuliner khas Jogja.',
    lokasi: 'Kota Yogyakarta',
    icon: Icons.storefront,
    rating: 4.6,
  ),
  TempatWisata(
    nama: 'Candi Prambanan',
    kategori: 'Budaya',
    deskripsi: 'Kompleks candi Hindu terbesar di Indonesia, dipersembahkan untuk Trimurti.',
    lokasi: 'Sleman, Yogyakarta',
    icon: Icons.temple_hindu,
    rating: 4.8,
  ),
  TempatWisata(
    nama: 'Kalibiru',
    kategori: 'Alam',
    deskripsi: 'Spot foto instagramable di perbukitan Menoreh dengan latar Waduk Sermo.',
    lokasi: 'Kulon Progo, Yogyakarta',
    icon: Icons.forest,
    rating: 4.4,
  ),
  TempatWisata(
    nama: 'Goa Pindul',
    kategori: 'Petualangan',
    deskripsi: 'Gua dengan sungai bawah tanah, populer untuk cave tubing yang seru.',
    lokasi: 'Gunungkidul, Yogyakarta',
    icon: Icons.water,
    rating: 4.6,
  ),
  TempatWisata(
    nama: 'Museum Sonobudoyo',
    kategori: 'Sejarah',
    deskripsi: 'Museum terlengkap di Jogja, menyimpan koleksi artefak budaya Jawa dan Bali.',
    lokasi: 'Kota Yogyakarta',
    icon: Icons.museum,
    rating: 4.3,
  ),
  TempatWisata(
    nama: 'Hutan Pinus Mangunan',
    kategori: 'Alam',
    deskripsi: 'Hutan pinus yang sejuk dengan spot foto estetik dan pemandangan alam indah.',
    lokasi: 'Bantul, Yogyakarta',
    icon: Icons.park,
    rating: 4.5,
  ),
];

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  // ✅ FIX: FormPage & TipsPage sudah terhubung, jadi 4 tab saja
  final List<Widget> _pages = const [
    HomePage(),
    FormPage(),
    TipsPage(),
    Scaffold(body: Center(child: Text('Profil'))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -2)),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: kPrimary,
          unselectedItemColor: kTextGrey,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
          unselectedLabelStyle: const TextStyle(fontSize: 11),
          // ✅ FIX: 4 tab, label sesuai isi halaman
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Beranda',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.edit_outlined),
              activeIcon: Icon(Icons.edit),
              label: 'Saran',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.lightbulb_outline),
              activeIcon: Icon(Icons.lightbulb),
              label: 'Tips',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _selectedKategori = 'Semua';
  final List<String> _kategoriList = ['Semua', 'Alam', 'Budaya', 'Sejarah', 'Petualangan', 'Kuliner'];

  List<TempatWisata> get _filtered {
    if (_selectedKategori == 'Semua') return daftarWisata;
    return daftarWisata.where((w) => w.kategori == _selectedKategori).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    return Scaffold(
      backgroundColor: kBackground,
      body: SafeArea(
        child: Scrollbar(
          thumbVisibility: true,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: filtered.length + 3,
            itemBuilder: (context, index) {
              // === HEADER ===
              if (index == 0) {
                return Container(
                  color: kPrimary,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.place, color: kSecondary, size: 22),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('WisataJogja', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20, letterSpacing: 0.5)),
                              Text('Explore Yogyakarta', style: TextStyle(color: Color(0xFFB0BEC5), fontSize: 11)),
                            ],
                          ),
                          const Spacer(),
                          const Icon(Icons.notifications_outlined, color: Colors.white, size: 24),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text('Selamat datang! 👋', style: TextStyle(color: Color(0xFFB0C4B0), fontSize: 13)),
                      const SizedBox(height: 2),
                      const Text('Cari destinasi wisata\nfavorit kamu?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20, height: 1.3)),
                      const SizedBox(height: 16),
                      Container(
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Cari destinasi wisata...',
                            hintStyle: const TextStyle(color: kTextGrey, fontSize: 14),
                            prefixIcon: const Icon(Icons.search, color: kSecondary),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              // === KATEGORI ===
              if (index == 1) {
                return Container(
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            const Text('Kategori', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: kTextDark)),
                            const Spacer(),
                            Text('Semua →', style: TextStyle(color: kSecondary, fontSize: 13, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: _kategoriList.map((k) {
                            final isSelected = _selectedKategori == k;
                            return GestureDetector(
                              onTap: () => setState(() => _selectedKategori = k),
                              child: Container(
                                margin: const EdgeInsets.only(right: 8),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isSelected ? kPrimary : kPrimaryLight,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  k,
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : kSecondary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                );
              }

              // === JUMLAH DESTINASI ===
              if (index == 2) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    children: [
                      Text('${filtered.length} Destinasi ditemukan', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: kTextDark)),
                      const Spacer(),
                      Text(_selectedKategori, style: const TextStyle(color: kSecondary, fontSize: 13, fontWeight: FontWeight.w500)),
                    ],
                  ),
                );
              }

              final wisata = filtered[index - 3];
              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: _WisataCard(wisata: wisata),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _WisataCard extends StatelessWidget {
  final TempatWisata wisata;
  const _WisataCard({required this.wisata});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: kPrimary.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: kPrimaryLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: kSecondary.withOpacity(0.3), width: 1.5),
              ),
              child: Icon(wisata.icon, color: kSecondary, size: 28),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(wisata.nama, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: kTextDark), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF8E1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFFFCC02)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star, size: 12, color: Color(0xFFFFCC02)),
                            const SizedBox(width: 2),
                            Text(wisata.rating.toString(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF9E6C00))),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: kPrimaryLight, borderRadius: BorderRadius.circular(6)),
                    child: Text(wisata.kategori, style: const TextStyle(fontSize: 11, color: kSecondary, fontWeight: FontWeight.w600)),
                  ),
                  const SizedBox(height: 6),
                  Text(wisata.deskripsi, style: const TextStyle(fontSize: 13, color: kTextGrey, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 13, color: kTextGrey),
                      const SizedBox(width: 3),
                      Expanded(child: Text(wisata.lokasi, style: const TextStyle(fontSize: 12, color: kTextGrey), overflow: TextOverflow.ellipsis)),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => DetailPage(wisata: wisata)),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(color: kPrimary, borderRadius: BorderRadius.circular(8)),
                          child: const Text('Detail', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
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