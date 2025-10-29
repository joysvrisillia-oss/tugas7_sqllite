class User {
  int? id;
  String? name;
  String? telepon;
  String? deskripsi;

  User({this.id, this.name, this.telepon, this.deskripsi});

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{};
    if (id != null) map['id'] = id;
    map['name'] = name ?? '';
    map['telepon'] = telepon ?? '';
    map['deskripsi'] = deskripsi ?? '';
    return map;
  }

  User.fromMap(Map<String, dynamic> map) {
    id = map['id'] as int?;
    name = map['name'] as String?;
    telepon = map['telepon'] as String?;
    deskripsi = map['deskripsi'] as String?;
  }
}
