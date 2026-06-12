import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/app_viewmodel.dart';

class ShalatView extends StatelessWidget {
  const ShalatView({super.key});

  @override
  Widget build(BuildContext context) {
    // Memanggil fetch data saat widget pertama kali dibangun
    final vm = Provider.of<AppViewModel>(context, listen: false);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9), // Warna latar belakang abu-abu sangat muda
      appBar: AppBar(
        title: const Text("Jadwal Shalat", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        foregroundColor: Colors.white,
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
      body: FutureBuilder(
        future: vm.fetchShalat(),
        builder: (context, snapshot) {
          return Consumer<AppViewModel>(
            builder: (context, value, child) {
              if (value.isLoading) {
                return const Center(child: CircularProgressIndicator(color: Colors.green));
              }
              if (value.errorShalat != null) {
                return Center(child: Text("Error: ${value.errorShalat}"));
              }
              
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: value.schedules.length,
                itemBuilder: (context, i) {
                  final d = value.schedules[i];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Header Kartu (Tanggal)
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                          decoration: BoxDecoration(
                            color: Colors.green.withOpacity(0.1),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.calendar_today_rounded, size: 18, color: Colors.green),
                              const SizedBox(width: 10),
                              Text(
                                d.tanggal,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Daftar Waktu Shalat
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              _rowShalat("Imsak", d.imsak, Icons.wb_twilight_rounded),
                              const Divider(height: 1),
                              _rowShalat("Subuh", d.subuh, Icons.brightness_3_rounded),
                              const Divider(height: 1),
                              _rowShalat("Dzuhur", d.dzuhur, Icons.wb_sunny_rounded),
                              const Divider(height: 1),
                              _rowShalat("Ashar", d.ashar, Icons.cloud_rounded),
                              const Divider(height: 1),
                              _rowShalat("Maghrib", d.maghrib, Icons.nightlight_round_rounded),
                              const Divider(height: 1),
                              _rowShalat("Isya", d.isya, Icons.dark_mode_rounded),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  // Widget Row yang dipercantik dengan Ikon dan Styling
  Widget _rowShalat(String label, String time, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: Colors.blueGrey),
          ),
          const SizedBox(width: 15),
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const Spacer(),
          Text(
            time,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.green,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}