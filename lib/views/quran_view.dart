import 'package:flutter/material.dart';
import '../viewmodel/app_viewmodel.dart';
import 'package:provider/provider.dart';

import 'detail_surat_view.dart';

class QuranView extends StatelessWidget {
  const QuranView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<AppViewModel>(context, listen: false);
    
    return Scaffold(
      appBar: AppBar(title: const Text("Al-Quran")),
      body: FutureBuilder(
        future: vm.getSurat(),
        builder: (context, snapshot) {
          return Consumer<AppViewModel>(
            builder: (context, value, child) {
              if (value.isLoading) return const Center(child: CircularProgressIndicator());
              return ListView.builder(
                itemCount: value.listSurat.length,
                itemBuilder: (context, index) {
                  final surat = value.listSurat[index];
                // Cari bagian ListTile di quran_view.dart lalu ubah jadi:
                  return ListTile(
                    leading: CircleAvatar(child: Text("${surat.nomor}")),
                    title: Text(surat.namaLatin),
                    subtitle: Text("${surat.tempatTurun} • ${surat.jumlahAyat} Ayat"),
                    trailing: Text(surat.nama, style: const TextStyle(fontSize: 20)),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailSuratView(
                            nomor: surat.nomor, 
                            nama: surat.namaLatin, surat: surat,
                          ),
                        ),
                      );
                    },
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