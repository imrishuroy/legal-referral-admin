import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
@injectable
class AuthDatasource {
  AuthDatasource({required FirebaseAuth firebaseAuth})
      : _firebaseAuth = firebaseAuth;
  final FirebaseAuth _firebaseAuth;
  Stream<User?> get user => _firebaseAuth.userChanges();
  String? get currentUserId => _firebaseAuth.currentUser?.uid;
  Future<User?> createAdmin({
    required String email,
    required String password,
  }) async {
    final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return userCredential.user;
  }
}
