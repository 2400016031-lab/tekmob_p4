import 'package:flutter/material.dart';
import '../main.dart';

class TipWisata {
  final String judul;
  final String isi;
  final IconData icon;

  const TipWisata({
    required this.judul,
    required this.isi,
    required this.icon,
  });
}

const List<TipWisata> _dataTips = [
  TipWisata(
    judul: 'Datang di pagi hari',
    isi: 'Kunjungi tempat wisata seperti Borobudur atau Prambanan sebelum pukul 08.00 untuk menghindari keramaian dan mendapatkan foto terbaik.',
    icon: Icons.wb_sunny_outlined,
  ),
  TipWisata(
    judul: 'Gunakan pakaian sopan',
    isi: 'Saat mengunjungi Keraton atau candi, kenakan pakaian yang sopan dan menutup lutut. Biasanya tersedia kain pinjaman di lokasi.',
    icon: Icons.checkroom_outlined,
  ),
  TipWisata(
    judul: 'Siapkan uang tunai',
    isi: 'Banyak warung makan, parkir, dan toko oleh-oleh di Malioboro belum menerima pembayaran digital. Siapkan uang tunai secukupnya.',
    icon: Icons.payments_outlined,
  ),
  TipWisata(
    judul: 'Gunakan TransJogja',
    isi: 'TransJogja adalah transportasi umum murah dan nyaman untuk berkeliling kota. Rutenya mencakup banyak destinasi wisata utama.',
    icon: Icons.directions_bus_outlined,
  ),
  TipWisata(
    judul: 'Waspada cuaca hujan',
    isi: 'Jogja bisa hujan tiba-tiba terutama sore hari. Selalu bawa jas hujan atau payung lipat saat berwisata alam seperti Kalibiru atau Mangunan.',
    icon: Icons.umbrella_outlined,
  ),
  TipWisata(
    judul: 'Coba kuliner lokal',
    isi: 'Jangan lewatkan gudeg, oseng mercon, dan bakpia. Untuk pengalaman terbaik, makan di warung lokal sekitar Malioboro atau Pasar Beringharjo.',
    icon: Icons.restaurant_outlined,
  ),
  TipWisata(
    judul: 'Beli tiket online',
    isi: 'Tiket masuk Borobudur dan Prambanan bisa dibeli online lebih murah dan praktis. Hindari calo di sekitar pintu masuk.',
    icon: Icons.confirmation_num_outlined,
  ),
  TipWisata(
    judul: 'Hindari musim liburan',
    isi: 'Lebaran, Natal, dan tahun baru membuat tempat wisata sangat padat. Jika bisa, pilih hari kerja untuk pengalaman lebih nyaman.',
    icon: Icons.event_available_outlined,
  ),
  TipWisata(
    judul: 'Tawar harga di pasar',
    isi: 'Di Pasar Beringharjo dan sekitar Malioboro, menawar harga adalah hal yang wajar. Mulai tawaran dari setengah harga yang disebutkan penjual.',
    icon: Icons.sell_outlined,
  ),
  TipWisata(
    judul: 'Jaga kebersihan',
    isi: 'Selalu buang sampah pada tempatnya, terutama di kawasan alam seperti Pantai Parangtritis dan Hutan Pinus Mangunan.',
    icon: Icons.eco_outlined,
  ),
];

class TipsPage extends StatefulWidget {
  const TipsPage({super.key});

  @override
  State<TipsPage> createState() => _TipsPageState();
}

class _TipsPageState extends State<TipsPage> {
  // Simulasi async seperti fetch API, tapi data sudah kita siapkan
  Future<List<TipWisata>> fetchTips() async {
    await Future.delayed(const Duration(seconds: 2)); // efek loading
    return _dataTips;
  }

  late Future<List<TipWisata>> _future;

  @override
  void initState() {
    super.initState();
    _future = fetchTips();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
        title: const Text('Tips Wisata', style: TextStyle(fontWeight: FontWeight.bold)),
        automaticallyImplyLeading: false,
      ),
      body: FutureBuilder<List<TipWisata>>(
        future: _future,
        builder: (context, snapshot) {
          // Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: kPrimary),
                  SizedBox(height: 16),
                  Text('Memuat tips wisata...', style: TextStyle(color: kTextGrey)),
                ],
              ),
            );
          }

          // Error
          else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.wifi_off, size: 60, color: kTextGrey),
                  const SizedBox(height: 16),
                  const Text('Gagal memuat data', style: TextStyle(color: kTextDark, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Silakan coba lagi', style: TextStyle(color: kTextGrey)),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () => setState(() => _future = fetchTips()),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Coba Lagi'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimary,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            );
          }

          // Data berhasil dimuat
          else {
            final data = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: data.length,
              itemBuilder: (context, i) {
                final tip = data[i];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(color: kPrimary.withOpacity(0.07), blurRadius: 8, offset: const Offset(0, 3)),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: kPrimaryLight,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(tip.icon, color: kSecondary, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tip.judul,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: kTextDark),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                tip.isi,
                                style: const TextStyle(fontSize: 12, color: kTextGrey, height: 1.5),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}