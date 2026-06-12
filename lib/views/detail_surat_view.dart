import 'package:flutter/material.dart';
import 'package:muslim_app2/models/surat_model.dart';
import '../repository/app_repository.dart';

class DetailSuratView extends StatelessWidget {
  final int nomor;
  final String nama;

  const DetailSuratView({super.key, required this.nomor, required this.nama, required SuratModel surat});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(nama)),
      body: FutureBuilder<List<dynamic>>(
        future: AppRepository().fetchAyat(nomor),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final listAyat = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: listAyat.length,
            itemBuilder: (context, index) {
              final ayat = listAyat[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "${ayat['teksArab']}",
                    textAlign: TextAlign.right,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text("${ayat['nomorAyat']}. ${ayat['teksIndonesia']}"),
                  const Divider(height: 30),
                ],
              );
            },
          );
        },
      ),
    );
  }
}