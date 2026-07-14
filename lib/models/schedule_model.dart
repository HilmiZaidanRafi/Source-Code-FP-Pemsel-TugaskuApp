class ScheduleModel {
  final String id;
  final String mataKuliah;
  final String hari;
  final String waktu;
  final String ruangan;

  ScheduleModel({
    required this.id,
    required this.mataKuliah,
    required this.hari,
    required this.waktu,
    this.ruangan = '',
  });

  factory ScheduleModel.fromMap(String id, Map<String, dynamic> map) {
    return ScheduleModel(
      id: id,
      mataKuliah: map['mataKuliah'] ?? '',
      hari: map['hari'] ?? '',
      waktu: map['waktu'] ?? '',
      ruangan: map['ruangan'] ?? '',
    );
  }
}