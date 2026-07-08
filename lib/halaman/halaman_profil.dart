import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ujian_dosbim_pab/halaman/halaman_login.dart';
import 'package:ujian_dosbim_pab/halaman/halaman_edit_profil.dart';

class HalamanProfil extends StatefulWidget {
  const HalamanProfil({super.key});

  @override
  State<HalamanProfil> createState() => _HalamanProfilState();
}

class _HalamanProfilState extends State<HalamanProfil> {
  String nama = "";
  String email = "";
  String nim = "";
  String prodi = "";

  @override
  void initState() {
    super.initState();
    _ambilDataProfil();
  }

  _ambilDataProfil() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      nama = prefs.getString('name') ?? "Nama Mahasiswa";
      email = prefs.getString('email') ?? "mahasiswa@untag-sby.ac.id";
      nim = prefs.getString('nim') ?? "1462200000"; 
      prodi = prefs.getString('prodi') ?? "Teknik Informatika";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Pengguna')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            children: [
              const CircleAvatar(radius: 50, backgroundColor: Colors.red, child: Icon(Icons.person, size: 60, color: Colors.white)),
              const SizedBox(height: 20),
              Text(nama, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              Text(nim, style: const TextStyle(fontSize: 16, color: Colors.grey)),
              const Divider(height: 30),
              ListTile(leading: const Icon(Icons.email, color: Colors.red), title: const Text("Email"), subtitle: Text(email)),
              ListTile(leading: const Icon(Icons.school, color: Colors.red), title: const Text("Program Studi"), subtitle: Text(prodi)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  await Navigator.push(context, MaterialPageRoute(builder: (context) => const HalamanEditProfil()));
                  _ambilDataProfil();
                }, 
                child: const Text('EDIT PROFIL'),
              ),
              const SizedBox(height: 20),
              TextButton.icon(
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HalamanLogin()));
                },
                icon: const Icon(Icons.logout, color: Colors.red),
                label: const Text('LOGOUT', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              )
            ],
          ),
        ),
      ),
    );
  }
}