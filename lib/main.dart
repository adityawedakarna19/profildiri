import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CVPage(),
    );
  }
}

class CVPage extends StatelessWidget {
  const CVPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Row(
        children: [
          // === Sidebar Kiri ===
          Container(
            width: 200,
            color: Colors.black87,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('images/DSC_1867copy.jpg')
                ),
                const SizedBox(height: 20),

                // Kontak   
                sectionTitle("KONTAK", Colors.white),
                const SizedBox(height: 8),
                contactItem(Icons.phone, "0822-XXXX-XXXX"),
                const SizedBox(height: 8),
                contactItem(Icons.email, "adityaXXXXXXXX@.com"),
                const SizedBox(height: 8),
                contactItem(Icons.location_on, "Jl.Suryanata kota Samarinda"),

                const SizedBox(height: 20),

                // Pendidikan
                sectionTitle("PENDIDIKAN", Colors.white),
                const Text(
                  "(2020-2023)\nSmkti Airangga\nMultimedia\n\n"
                  "(2023-2026)\nUniversitas Mulawarman\nTeknik Informatika",
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),

                const SizedBox(height: 20),

                
                sectionTitle("KEMAMPUAN", Colors.white),
                const Text(
                  "•Desain\n• Video",
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),

          // === Konten Kanan ===
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(24),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nama
                    const Text(
                      "Aditya Wedakarna",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      "Mahasiswa",
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    const SizedBox(height: 20),

                    // Profil
                    sectionTitle("PROFIL", Colors.black),
                    const SizedBox(height: 8),
                    const Text(
                      "Saya lulusan SMK jurusan Multimedia dari SMKTI Airlangga. "
                      "Sekarang saya sedang menempuh studi Informatika di Universitas Mulawarman. "
                      "Saya memiliki dasar-dasar desain multimedia dan pemrograman yang saya pelajari di SMK, "
                      "dan melanjutkan pengembangan keterampilan teknis dan logika pemrograman di bangku kuliah.",
                      style: TextStyle(fontSize: 14),
                    ),

                  
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget Reusable
  Widget sectionTitle(String text, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.9),
        borderRadius: BorderRadius.circular(8),
      ),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        text,
        style: TextStyle(
          color: color == Colors.black ? Colors.white : Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget contactItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.white70),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
        ),
      ],
    );
  }
}