import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/doa_model.dart';

class AddDoaScreen extends StatefulWidget {
  const AddDoaScreen({super.key});

  @override
  State<AddDoaScreen> createState() => _AddDoaScreenState();
}

class _AddDoaScreenState extends State<AddDoaScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController judulController = TextEditingController();
  final TextEditingController arabController = TextEditingController();
  final TextEditingController latinController = TextEditingController();
  final TextEditingController artiController = TextEditingController();

  bool isLoading = false;

  Future<void> simpanDoa() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    final doa = Doa(
      judul: judulController.text.trim(),
      arab: arabController.text.trim(),
      latin: latinController.text.trim(),
      arti: artiController.text.trim(),
      favorite: 0,
    );

    await DatabaseHelper.instance.insertDoa(doa);

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Doa berhasil ditambahkan"),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    judulController.dispose();
    arabController.dispose();
    latinController.dispose();
    artiController.dispose();
    super.dispose();
  }

  InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Doa"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: Column(
            children: [

              TextFormField(
                controller: judulController,
                decoration: inputDecoration("Judul Doa"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Judul tidak boleh kosong";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: arabController,
                maxLines: 4,
                textAlign: TextAlign.right,
                decoration: inputDecoration("Tulisan Arab"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Doa Arab tidak boleh kosong";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: latinController,
                maxLines: 3,
                decoration: inputDecoration("Tulisan Latin"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Latin tidak boleh kosong";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: artiController,
                maxLines: 4,
                decoration: inputDecoration("Arti Doa"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Arti tidak boleh kosong";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton.icon(
                  onPressed: isLoading ? null : simpanDoa,

                  icon: isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.save),

                  label: Text(
                    isLoading
                        ? "Menyimpan..."
                        : "SIMPAN",
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}