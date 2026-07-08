import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HalamanEditProfil extends StatefulWidget {
  const HalamanEditProfil({super.key});

  @override
  State<HalamanEditProfil> createState() => _HalamanEditProfilState();
}

class _HalamanEditProfilState extends State<HalamanEditProfil> {
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _muatDataLama();
  }

  _muatDataLama() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _namaController.text = prefs.getString('name') ?? "";
      _emailController.text = prefs.getString('email') ?? "";
    });
  }

  _simpanPerubahan() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', _namaController.text);
    await prefs.setString('email', _emailController.text);
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profil berhasil diperbarui!')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Edit Profil')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            TextFormField(controller: _namaController, decoration: const InputDecoration(labelText: 'Nama Lengkap', border: OutlineInputBorder())),
            const SizedBox(height: 15),
            TextFormField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email Baru', border: OutlineInputBorder())),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: _simpanPerubahan, style: ElevatedButton.styleFrom(backgroundColor: Colors.green), child: const Text('SIMPAN')),
                ElevatedButton(onPressed: () => Navigator.pop(context), style: ElevatedButton.styleFrom(backgroundColor: Colors.grey), child: const Text('BATAL')),
              ],
            )
          ],
        ),
      ),
    );
  }
}