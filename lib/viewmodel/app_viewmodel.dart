import 'package:flutter/material.dart';
import 'package:muslim_app2/models/shalat_schedule_model.dart';
import '../models/surat_model.dart';
import '../models/doa_model.dart';
import '../repository/app_repository.dart';

class AppViewModel extends ChangeNotifier {
  final AppRepository _repo = AppRepository();

  List<SuratModel> listSurat = [];
  List<DoaModel> listDoa = [];
  List<ShalatDaySchedule> schedules = [];
  String? errorShalat;
  bool isLoading = false;

  AppViewModel(AppRepository read);

  Future<void> getSurat() async {
    isLoading = true;
    notifyListeners();
    try {
      listSurat = await _repo.fetchSurat();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getDoa() async {
    isLoading = true;
    notifyListeners();
    try {
      listDoa = await _repo.fetchDoa();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchShalat() async {
    isLoading = true;
    notifyListeners();
    
    try {
      // Contoh ID Kota 1206 (Bandung) sesuai PDF [cite: 295]
      final res = await _repo.getMonthlyShalat(1206, 2025, 1);
      schedules = res.schedules;
    } catch (e) {
      e.toString();
      schedules = [];
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}