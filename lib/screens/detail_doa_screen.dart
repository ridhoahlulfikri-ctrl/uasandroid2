import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/doa_model.dart';

class DetailDoaScreen extends StatefulWidget {
  final Doa doa;
  final VoidCallback? onFavoriteChanged;

  const DetailDoaScreen({
    super.key,
    required this.doa,
    this.onFavoriteChanged,
  });

  @override
  State<DetailDoaScreen> createState() => _DetailDoaScreenState();
}

class _DetailDoaScreenState extends State<DetailDoaScreen> {
  late Doa doa;

  @override
  void initState() {
    super.initState();
    doa = widget.doa;
  }

  Future<void> toggleFavorite() async {
    if (doa.id != null) {
      await DatabaseHelper.instance.toggleFavorite(doa);
    }

    setState(() {
      doa.favorite = doa.favorite == 1 ? 0 : 1;
    });

    widget.onFavoriteChanged?.call();
  }

  Widget buildSection(String title, String value,
      {double fontSize = 18, TextAlign align = TextAlign.left}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.green,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.green.shade100),
          ),
          child: Text(
            value,
            textAlign: align,
            style: TextStyle(fontSize: fontSize, height: 1.5),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isFavorite = doa.favorite == 1;

    return Scaffold(
      backgroundColor: const Color(0xFFF7FAF2),
      appBar: AppBar(
        title: Text(doa.judul),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: [Colors.green.shade700, Colors.green.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.menu_book, color: Colors.white),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          doa.judul,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isFavorite ? 'Tersimpan sebagai favorit' : 'Bisa disimpan ke favorit',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            buildSection('Arab', doa.arab, fontSize: 28, align: TextAlign.right),
            const SizedBox(height: 20),
            buildSection('Latin', doa.latin),
            const SizedBox(height: 20),
            buildSection('Arti', doa.arti),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: toggleFavorite,
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: Colors.white,
                ),
                label: Text(
                  isFavorite ? 'Hapus dari Favorit' : 'Tambah ke Favorit',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isFavorite ? Colors.red : Colors.green.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}