import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final TextEditingController _titleController = TextEditingController();
  final FirestoreService _firestoreService = FirestoreService();

  void saveData() async {
    if (_titleController.text.isEmpty) return;

    await _firestoreService.addItem(_titleController.text);

    if (!mounted) return;
    Navigator.pop(context); // balik ke Home
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Data'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Judul Tugas',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveData,
                child: const Text('Simpan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
