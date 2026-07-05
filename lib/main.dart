import 'package:flutter/material.dart';
import 'generate_qr.dart';
import 'scan_qr.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter QR Code",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF6366F1), 
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      ),
      home: const MainMenuPage(),
    );
  }
}

class MainMenuPage extends StatelessWidget {
  const MainMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Header Gradasi Modern
          Container(
            height: 220,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF4F46E5), Color(0xFF06B6D4)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
          ),
          
          // Konten Utama
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  // Judul Aplikasi Elegan
                  const Text(
                    "QR Code Workspace",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const Text(
                    "Pilih menu untuk memulai aksi",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 40),
                  
                  // Menu List dalam bentuk Card Modern
                  Expanded(
                    child: ListView(
                      children: [
                        // Tombol / Menu Generate QR
                        _buildMenuCard(
                          context,
                          title: "Menu Generate QR Code",
                          subtitle: "Buat kode QR instan dari data teks atau URL",
                          icon: Icons.qr_code, // DIUBAH: Menggunakan ikon bawaan standar yang pasti ada
                          startColor: const Color(0xFF6366F1),
                          endColor: const Color(0xFF4F46E5),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const GenerateQRCodePage()),
                            );
                          },
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Tombol / Menu Scan QR
                        _buildMenuCard(
                          context,
                          title: "Menu Scan QR Code",
                          subtitle: "Pindai kode QR secara langsung menggunakan kamera",
                          icon: Icons.center_focus_weak, // DIUBAH: Menggunakan ikon scanner alternatif yang universal
                          startColor: const Color(0xFF06B6D4),
                          endColor: const Color(0xFF0891B2),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const ScanQRPage()),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  
                  // Footer Penanda Tugas
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 16.0),
                      child: Text(
                        "TUGAS MODUL FLUTTER QR CODE",
                        style: TextStyle( // DIPERBAIKI: Parameter style diletakkan dengan benar di dalam widget Text
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget Helper untuk membuat tombol Card
  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color startColor,
    required Color endColor,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: startColor.withAlpha(76), // DIPERBAIKI: Menggantikan .withOpacity() yang deprecated di versi baru kamu
            blurRadius: 12,
            offset: const Offset(0, 6),
          )
        ],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                // Lingkaran Ikon Bergradasi
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [startColor, endColor],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: Colors.white, size: 30),
                ),
                const SizedBox(width: 16),
                
                // Teks Menu
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Panah Indikator Kanan
                Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey[400], size: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}