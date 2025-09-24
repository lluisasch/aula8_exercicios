class User {
  String? id;
  String name;
  String email;

  User({this.id, required this.name, required this.email});

  Map<String, dynamic> toMap() => {'name': name, 'email': email};

  factory User.fromMap(Map<String, dynamic> map, String id) =>
      User(id: id, name: map['name'], email: map['email']);
}