class UserModel {
  final String uid;
  final String nama;
  final String namaLengkap;
  final String email;
  final String prodi;
  final String semester;
  final String? fotoUrl;

  UserModel({
    required this.uid,
    required this.nama,
    required this.namaLengkap,
    required this.email,
    this.prodi = '',
    this.semester = '',
    this.fotoUrl,
  });

  factory UserModel.fromMap(String uid, Map<String, dynamic> map) {
    return UserModel(
      uid: uid,
      nama: map['nama'] ?? '',
      namaLengkap: map['namaLengkap'] ?? '',
      email: map['email'] ?? '',
      prodi: map['prodi'] ?? '',
      semester: map['semester'] ?? '',
      fotoUrl: map['fotoUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nama': nama,
      'namaLengkap': namaLengkap,
      'email': email,
      'prodi': prodi,
      'semester': semester,
      'fotoUrl': fotoUrl,
    };
  }
}
