import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'translation_service.dart';

class AuthService extends GetxService {
  static AuthService get to => Get.find();

  AuthService([this._auth]);

  final FirebaseAuth? _auth;
  StreamSubscription<User?>? _subscription;

  final isLoggedIn = false.obs;
  final email = ''.obs;
  final uid = ''.obs;

  FirebaseAuth get _firebase => _auth ?? FirebaseAuth.instance;

  @override
  void onInit() {
    super.onInit();
    _apply(_auth?.currentUser);
    _subscription = _auth?.authStateChanges().listen(_apply);
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }

  void _apply(User? user) {
    isLoggedIn.value = user != null;
    email.value = user?.email ?? '';
    uid.value = user?.uid ?? '';
  }

  Future<void> login(String email, String password) async {
    final result = await _firebase.signInWithEmailAndPassword(email: email.trim(), password: password);
    _apply(result.user);
  }

  Future<void> register(String email, String password) async {
    final result = await _firebase.createUserWithEmailAndPassword(email: email.trim(), password: password);
    _apply(result.user);
  }

  static bool get _nativeGoogle => !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<void>? _googleReady;

  Future<void> loginWithGoogle() async {
    final UserCredential result;
    if (_nativeGoogle) {
      await (_googleReady ??= GoogleSignIn.instance.initialize());
      final account = await GoogleSignIn.instance.authenticate();
      final credential = GoogleAuthProvider.credential(idToken: account.authentication.idToken);
      result = await _firebase.signInWithCredential(credential);
    } else {
      final provider = GoogleAuthProvider();
      result = kIsWeb
          ? await _firebase.signInWithPopup(provider)
          : await _firebase.signInWithProvider(provider);
    }
    _apply(result.user);
  }

  static bool isCancelled(Object error) =>
      (error is GoogleSignInException && error.code == GoogleSignInExceptionCode.canceled) ||
      error is FirebaseAuthException &&
          const ['web-context-canceled', 'popup-closed-by-user', 'canceled'].contains(error.code);

  Future<void> logout() async {
    await _firebase.signOut();
    if (_googleReady != null) await GoogleSignIn.instance.signOut();
    _apply(null);
  }

  static String errorMessage(Object error) {
    final code = switch (error) {
      FirebaseAuthException() => error.code,
      GoogleSignInException() => error.code.name,
      _ => '',
    };
    return switch (code) {
      'email-already-in-use' => 'Email ini sudah terdaftar. Silakan masuk.'.t,
      'invalid-email' => 'Format email tidak valid.'.t,
      'weak-password' => 'Kata sandi terlalu lemah. Gunakan minimal 6 karakter.'.t,
      'user-not-found' || 'wrong-password' || 'invalid-credential' => 'Email atau kata sandi salah.'.t,
      'user-disabled' => 'Akun ini telah dinonaktifkan.'.t,
      'too-many-requests' => 'Terlalu banyak percobaan. Coba lagi nanti.'.t,
      'network-request-failed' => 'Koneksi internet bermasalah.'.t,
      _ => '${'Terjadi kesalahan. Silakan coba lagi.'.t}${code.isEmpty ? '' : ' ($code)'}',
    };
  }
}
