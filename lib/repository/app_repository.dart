import 'dart:convert';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import 'package:muslim_app2/models/shalat_schedule_model.dart';
import '../models/surat_model.dart';
import '../models/doa_model.dart';

class AppRepository {
  // Ambil Daftar Surat
  Future<List<SuratModel>> fetchSurat() async {
    final response = await http.get(Uri.parse('https://equran.id/api/v2/surat'));
    if (response.statusCode == 200) {
      List data = json.decode(response.body)['data'];
      return data.map((e) => SuratModel.fromJson(e)).toList();
    }
    throw Exception('Gagal muat surat');
  }

  // Ambil Detail Ayat (Ini yang dipanggil DetailSuratView)
  Future<List<dynamic>> fetchAyat(int nomorSurat) async {
    final response = await http.get(Uri.parse('https://equran.id/api/v2/surat/$nomorSurat'));
    if (response.statusCode == 200) {
      return json.decode(response.body)['data']['ayat'];
    }
    throw Exception('Gagal muat ayat');
  }

  // Ambil Doa (API ini return LIST langsung, bukan Map)
  Future<List<DoaModel>> fetchDoa() async {
    try {
      final response = await http.get(Uri.parse('https://doa-doa-api-ahmadramadhan.fly.dev/api'));
      if (response.statusCode == 200) {
        List data = json.decode(response.body);
        return data.map((e) => DoaModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  // Tambahkan di dalam class AppRepository yang sudah ada
  Future<ShalatScheduleResponse> getMonthlyShalat(int cityId, int year, int month) async {
    final url = Uri.parse('https://api.myquran.com/v2/sholat/jadwal/$cityId/$year/$month');
    final res = await http.get(url);
    
    if (res.statusCode == 200) {
      final jsonMap = json.decode(res.body);
      return ShalatScheduleResponse.fromJson(jsonMap);
    } else {
      throw Exception('Gagal mengambil data jadwal shalat');
    }
  }
}