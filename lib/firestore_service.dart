import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;

  Future<void> addUser(User user) async {
    await _db.collection('users').add(user.toMap());
  }

  Stream<List<User>> getUsers() {
    return _db.collection('users').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => User.fromMap(doc.data(), doc.id)).toList());
  }
}