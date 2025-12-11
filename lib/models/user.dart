class User {
  final int? id;
  final String name;
  final String senha;
  DateTime createdAt;

  User({this.id, required this.name, required this.senha, DateTime? createdAt})
    : this.createdAt = createdAt ?? DateTime.now();

  factory User.fromJson(Map<String, dynamic> toJson) {
    return User(
      id: toJson["id"] as int?,
      name: toJson["name"] as String,
      senha: toJson["senha"] as String,
      createdAt: DateTime.parse(toJson["createdAt"] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "senha": senha,
      "createdAt": createdAt.toIso8601String(),
    };
  }

  User copyWith({int? id, String? name, String? senha, DateTime? createdAt}) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      senha: senha ?? this.senha,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
