import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/app_viewmodel.dart';

class DoaView extends StatelessWidget {
  const DoaView({super.key});

  @override
  Widget build(BuildContext context) {
    // Panggil fetch data saat widget pertama kali dibangun
    final vm = Provider.of<AppViewModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text("Doa Harian")),
      body: FutureBuilder(
        future: vm.getDoa(), // Memastikan fungsi dipanggil
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          return Consumer<AppViewModel>(
            builder: (context, value, child) {
              if (value.listDoa.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Data doa tidak ditemukan."),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () => vm.getDoa(),
                        child: const Text("Coba Lagi"),
                      ),
                      const Text("\nJika di Web, pastikan jalankan dengan flag: \n--disable-web-security", 
                        textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.red)),
                    ],
                  ),
                );
              }

              return ListView.builder(
                itemCount: value.listDoa.length,
                itemBuilder: (context, index) {
                  final doa = value.listDoa[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: ExpansionTile(
                      title: Text(doa.doa, style: const TextStyle(fontWeight: FontWeight.bold)),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(doa.ayat, textAlign: TextAlign.right, 
                                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 10),
                              Text(doa.latin, style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.blue)),
                              const SizedBox(height: 10),
                              Text(doa.artinya),
                            ],
                          ),
                        )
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
}