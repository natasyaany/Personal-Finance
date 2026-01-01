import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();
  User? _user;

  User? get user => _user;

  bool get isAuthenticated => _user != null;

  AuthProvider() {
    _authService.authStateChanges.listen((User? user) {
      _user = user;
      notifyListeners();
    });
  }

  Future<void> signIn(String email, String password) async {
    final userCredential = await _authService.signInWithEmailAndPassword(email, password);

    // Cek userCredential dulu (karena nullable), baru user-nya
    if (userCredential == null) {
      throw Exception('Login gagal, coba lagi');
    }

    final user = userCredential.user;
    if (user == null) {
      throw Exception('Login gagal, user tidak ditemukan');
    }

    // Cek apakah user ada di Firestore (opsional, tidak wajib)
    final userDoc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
    if (!userDoc.exists) {
      // Buat data user jika belum ada
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }

 Future<void> register(
  String fullName,
  String phoneNumber,
  String email,
  String password,
) async {
  final userCredential =
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
    email: email,
    password: password,
  );

  await FirebaseFirestore.instance
      .collection('users')
      .doc(userCredential.user!.uid)
      .set({
    'fullName': fullName,
    'phoneNumber': phoneNumber,
    'email': email,
    'createdAt': Timestamp.now(),
  });
}

  Future<Map<String, dynamic>?> getUserProfile() async {
    final currentUser = _user;
    if (currentUser == null) return null;
    return await _firestoreService.getUserProfile(currentUser.uid);
  }

  Future<void> signOut() async {
    await _authService.signOut();
  }
}
