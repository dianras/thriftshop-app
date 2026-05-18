import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:luvit/pages/login.dart';

void main() {
  runApp(const LuvitApp());
}

class LuvitApp extends StatelessWidget {
  const LuvitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Luvit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF6B6B),
          primary: const Color(0xFFFF6B6B),
          secondary: const Color(0xFFFFD93D),
          surface: const Color(0xFFFFFDF9),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFFDF9),
        fontFamily: 'Poppins',
        textTheme: GoogleFonts.poppinsTextTheme(),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF5F5F5),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFFF6B6B), width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF6B6B),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            elevation: 0,
          ),
        ),
        useMaterial3: true,
      ),
      // Diarahkan langsung ke halaman tes mandiri
      home: const TestProductPage(), 
    );
  }
}

// --- HALAMAN TESTING API MANDIRI ---
class TestProductPage extends StatelessWidget {
  const TestProductPage({super.key});

  Future<List<dynamic>> fetchProducts() async {
    // Memanggil IP iMac kamu
    final response = await http.get(Uri.parse('http://192.168.1.94:8000/api/products')); 

    if (response.statusCode == 200) {
      Map<String, dynamic> body = json.decode(response.body);
      return body['list']; 
    } else {
      throw Exception('Gagal mengambil data dari API');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Luvit Thrift API Test', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFFFF6B6B),
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<dynamic>>(
        future: fetchProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFFFF6B6B)));
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Error: ${snapshot.error}\n\n1. Pastikan php artisan serve aktif.\n2. Pastikan HP Samsung & iMac terhubung ke Wi-Fi yang sama.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final products = snapshot.data!;
          if (products.isEmpty) {
            return const Center(child: Text('Database kosong. Jalankan db:seed dulu gann!'));
          }

          return ListView.builder(
            itemCount: products.length,
            padding: const EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final prod = products[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  title: Text(prod['title'] ?? 'No Title', style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text('Rp ${prod['price']}', style: const TextStyle(color: Color(0xFFFF6B6B), fontWeight: FontWeight.w600)),
                      Text('Kondisi: ${prod['condition'] ?? '-'} | Lokasi: ${prod['location'] ?? '-'}', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                    ],
                  ),
                  trailing: const Icon(Icons.check_circle, color: Colors.green),
                  onTap: () {
                    // Sementara kita tampilkan dialog detail kecil dulu agar tidak error
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(prod['title'] ?? 'Detail'),
                        content: Text(prod['description'] ?? 'Tidak ada deskripsi.'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Tutup'),
                          )
                        ],
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}