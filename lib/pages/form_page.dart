import 'package:flutter/material.dart';
import '../main.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _lokasiController = TextEditingController();
  final _deskripsiController = TextEditingController();
  String _selectedKategori = 'Alam';
  bool _submitted = false;

  final List<String> _kategoriList = ['Alam', 'Budaya', 'Sejarah', 'Petualangan', 'Kuliner'];

  @override
  void dispose() {
    _namaController.dispose();
    _lokasiController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      setState(() => _submitted = true);
    }
  }

  void _reset() {
    _formKey.currentState!.reset();
    _namaController.clear();
    _lokasiController.clear();
    _deskripsiController.clear();
    setState(() {
      _selectedKategori = 'Alam';
      _submitted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
        title: const Text('Saran Wisata', style: TextStyle(fontWeight: FontWeight.bold)),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: _submitted ? _buildSuccessView() : _buildFormView(),
      ),
    );
  }

  Widget _buildFormView() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header info
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: kPrimaryLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: const [
                Icon(Icons.info_outline, color: kPrimary, size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Punya rekomendasi wisata? Isi form di bawah ini!',
                    style: TextStyle(color: kPrimary, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Nama wisata
          const Text('Nama Tempat Wisata', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: kTextDark)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _namaController,
            decoration: InputDecoration(
              hintText: 'Contoh: Pantai Kukup',
              hintStyle: const TextStyle(color: kTextGrey),
              prefixIcon: const Icon(Icons.place, color: kPrimary),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: kPrimary, width: 1.5)),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) return 'Nama wisata tidak boleh kosong';
              if (value.length < 3) return 'Nama minimal 3 karakter';
              return null;
            },
          ),
          const SizedBox(height: 16),

          // Lokasi
          const Text('Lokasi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: kTextDark)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _lokasiController,
            decoration: InputDecoration(
              hintText: 'Contoh: Gunungkidul, Yogyakarta',
              hintStyle: const TextStyle(color: kTextGrey),
              prefixIcon: const Icon(Icons.location_on, color: kPrimary),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: kPrimary, width: 1.5)),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) return 'Lokasi tidak boleh kosong';
              return null;
            },
          ),
          const SizedBox(height: 16),

          // Kategori
          const Text('Kategori', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: kTextDark)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedKategori,
                isExpanded: true,
                icon: const Icon(Icons.keyboard_arrow_down, color: kPrimary),
                items: _kategoriList.map((k) {
                  return DropdownMenuItem(value: k, child: Text(k));
                }).toList(),
                onChanged: (val) => setState(() => _selectedKategori = val!),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Deskripsi
          const Text('Deskripsi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: kTextDark)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _deskripsiController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Ceritakan tentang tempat wisata ini...',
              hintStyle: const TextStyle(color: kTextGrey),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: kPrimary, width: 1.5)),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) return 'Deskripsi tidak boleh kosong';
              if (value.length < 10) return 'Deskripsi minimal 10 karakter';
              return null;
            },
          ),
          const SizedBox(height: 32),

          // Tombol Submit (ElevatedButton)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.send),
              label: const Text('Kirim Saran', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Tombol Reset (OutlinedButton)
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset Form', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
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
    );
  }

  Widget _buildSuccessView() {
    return Column(
      children: [
        const SizedBox(height: 40),
        Center(
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: kPrimaryLight,
              borderRadius: BorderRadius.circular(50),
            ),
            child: const Icon(Icons.check_circle, color: kPrimary, size: 60),
          ),
        ),
        const SizedBox(height: 24),
        const Text('Saran Terkirim!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: kTextDark)),
        const SizedBox(height: 12),
        Text(
          'Terima kasih sudah merekomendasikan\n${_namaController.text}!',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14, color: kTextGrey, height: 1.5),
        ),
        const SizedBox(height: 32),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _reset,
            icon: const Icon(Icons.add),
            label: const Text('Tambah Saran Lain'),
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
      ],
    );
  }
}