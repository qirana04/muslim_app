class DoaModel {
  String doa;
  String ayat;
  String latin;
  String artinya;

  DoaModel({
    required this.doa,
    required this.ayat,
    required this.latin,
    required this.artinya,
  });

  factory DoaModel.fromJson(Map<String, dynamic> json) {
    return DoaModel(
      // Tambahkan default value "" jika null agar tidak error
      doa: json['doa'] ?? "",
      ayat: json['ayat'] ?? "",
      latin: json['latin'] ?? "",
      artinya: json['artinya'] ?? "",
    );
  }
}