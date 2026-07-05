import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/doa_model.dart';

class EditDoaScreen extends StatefulWidget {
  final Doa doa;

  const EditDoaScreen({
    super.key,
    required this.doa,
  });

  @override
  State<EditDoaScreen> createState() => _EditDoaScreenState();
}

class _EditDoaScreenState extends State<EditDoaScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController judulController;
  late TextEditingController arabController;
  late TextEditingController latinController;
  late TextEditingController artiController;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    judulController = TextEditingController(text: widget.doa.judul);
    arabController = TextEditingController(text: widget.doa.arab);
    latinController = TextEditingController(text: widget.doa.latin);
    artiController = TextEditingController(text: widget.doa.arti);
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

  Future<void> updateDoa() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    final doa = Doa(
      id: widget.doa.id,
      judul: judulController.text.trim(),
      arab: arabController.text.trim(),
      latin: latinController.text.trim(),
      arti: artiController.text.trim(),
      favorite: widget.doa.favorite,
    );

    await DatabaseHelper.instance.updateDoa(doa);

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Doa berhasil diperbarui"),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Doa"),
        backgroundColor: Colors.orange,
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
                    return "Tulisan Arab tidak boleh kosong";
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
                    return "Tulisan Latin tidak boleh kosong";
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
                  onPressed: isLoading ? null : updateDoa,

                  icon: isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.save),

                  label: Text(
                    isLoading
                        ? "Memperbarui..."
                        : "UPDATE DOA",
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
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