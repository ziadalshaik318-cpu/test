import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepository {
  AuthRepository();

  static final AuthRepository instance = AuthRepository();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ==========================
  // Register
  // ==========================

  Future<void> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String role,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final uid = credential.user!.uid;

    await _firestore.collection("users").doc(uid).set({
      "uid": uid,
      "fullName": fullName,
      "email": email,
      "phone": phone,
      "role": role,
      "active": true,
      "createdAt": FieldValue.serverTimestamp(),
      "lastLogin": FieldValue.serverTimestamp(),
    });
  }

  // ==========================
  // Login
  // ==========================

  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    await _firestore.collection("users").doc(credential.user!.uid).update({
      "lastLogin": FieldValue.serverTimestamp(),
    });

    return credential;
  }

  // ==========================
  // Logout
  // ==========================

  Future<void> logout() async {
    await _auth.signOut();
  }

  // ==========================
  // Reset Password
  // ==========================

  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(
      email: email,
    );
  }

  // ==========================
  // Current User
  // ==========================

  User? get currentUser => _auth.currentUser;

  // ==========================
  // Auth State
  // ==========================

  Stream<User?> authStateChanges() {
    return _auth.authStateChanges();
  }
}
