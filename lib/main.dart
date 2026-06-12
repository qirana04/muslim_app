import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import Services & ViewModels
import 'package:muslim_app2/services/gemini_services.dart';
import 'package:muslim_app2/viewmodel/app_viewmodel.dart';
import 'package:muslim_app2/viewmodel/chat_view_model.dart';
import 'package:muslim_app2/repository/app_repository.dart';

// Import Views
import 'package:muslim_app2/views/quran_view.dart';
import 'package:muslim_app2/views/doa_view.dart';
import 'package:muslim_app2/views/shalat_view.dart';
import 'package:muslim_app2/views/chat_page.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // 1. Menyediakan Repository
        Provider(create: (_) => AppRepository()),
        
        // 2. Menyediakan Service Gemini (Ganti API_KEY dengan milikmu)
        Provider(
          create: (_) => GeminiService('AIzaSyDGdT7DUJ9YvOKBM_3M6JQ_72-TsVtgkvU'),
        ),
        
        // 3. Menyediakan ViewModels yang bergantung pada Repository/Service di atas
        ChangeNotifierProvider(
          create: (context) => AppViewModel(context.read<AppRepository>()),
        ),
        ChangeNotifierProvider(
          create: (context) => ChatViewModel(context.read<GeminiService>()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Muslim App 2',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
          fontFamily: 'Poppins',
        ),
        home: const HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FBF8),
      body: Stack(
        children: [
          // Header Background (Hijau Gradient)
          Container(
            height: MediaQuery.of(context).size.height * 0.3,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  const Text(
                    "Assalamualaikum,",
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                  const Text(
                    "Selamat Beribadah",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 40),
                  
                  // Menu List
                  Expanded(
                    child: ListView(
                      physics: const BouncingScrollPhysics(),
                      children: [
                        _buildWideMenuCard(
                          context,
                          title: "Tanya AI (Gemini)",
                          subtitle: "Konsultasi agama & lainnya",
                          icon: Icons.auto_awesome_rounded,
                          color: Colors.purple,
                          // Menggunakan ChatPage dari import views/chat_page.dart
                          destination: ChatPage(), 
                        ),
                        _buildWideMenuCard(
                          context,
                          title: "Baca Al-Quran",
                          subtitle: "Baca ayat suci setiap hari",
                          icon: Icons.menu_book_rounded,
                          color: Colors.green,
                          destination: const QuranView(),
                        ),
                        _buildWideMenuCard(
                          context,
                          title: "Jadwal Shalat",
                          subtitle: "Waktu shalat wilayah Anda",
                          icon: Icons.access_time_filled_rounded,
                          color: Colors.blue,
                          destination: const ShalatView(),
                        ),
                        _buildWideMenuCard(
                          context,
                          title: "Kumpulan Doa",
                          subtitle: "Doa harian dan mustajab",
                          icon: Icons.wb_sunny_rounded,
                          color: Colors.orange,
                          destination: const DoaView(),
                        ),
                      ],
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

  // Widget Helper untuk membuat kartu menu yang lebar
  Widget _buildWideMenuCard(BuildContext context,
      {required String title,
      required String subtitle,
      required IconData icon,
      required Color color,
      required Widget destination}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => destination)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, size: 30, color: color),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded,
                  size: 16, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }
}