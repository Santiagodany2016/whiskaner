// STUB DE AUTENTICACIÓN - SIN FIREBASE
// Este archivo reemplaza toda la funcionalidad de autenticación sin usar Firebase

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// Clase simple para usuario
class BaseAuthUser {
  final String uid;
  final String email;
  final String displayName;
  final String photoURL;

  BaseAuthUser({
    required this.uid,
    required this.email,
    required this.displayName,
    this.photoURL = '',
  });

  bool get loggedIn => uid.isNotEmpty;
}

// Usuario por defecto (siempre logueado)
final BaseAuthUser _defaultUser = BaseAuthUser(
  uid: 'default_user',
  email: 'user@whiskaner.com',
  displayName: 'Usuario Whiskaner',
);

// Variables globales que reemplazan Firebase Auth
BaseAuthUser? get currentUser => _defaultUser;
String get currentUserUid => _defaultUser.uid;
String get currentUserEmail => _defaultUser.email;
String get currentUserDisplayName => _defaultUser.displayName;
String get currentUserPhoto => _defaultUser.photoURL;

// Manager de autenticación stub
class AuthManager {
  BaseAuthUser? get currentUser => _defaultUser;

  // Simula creación de cuenta (siempre exitosa)
  Future<BaseAuthUser?> createAccountWithEmail(
      dynamic context, String email, String password) async {
    if (kDebugMode) {
      print('Stub: Account created for $email');
    }
    return _defaultUser;
  }

  // Simula inicio de sesión (siempre exitoso)
  Future<BaseAuthUser?> signInWithEmail(
      dynamic context, String email, String password) async {
    if (kDebugMode) {
      print('Stub: Signed in as $email');
    }
    return _defaultUser;
  }

  // Simula cierre de sesión
  Future<void> signOut() async {
    if (kDebugMode) {
      print('Stub: Signed out');
    }
  }
}

// Instancia global del manager
final AuthManager authManager = AuthManager();

// Funciones adicionales stub
Future<void> sendPasswordResetEmail(String email) async {
  if (kDebugMode) {
    print('Stub: Password reset email sent to $email');
  }
}

Future<void> deleteUser() async {
  if (kDebugMode) {
    print('Stub: User deleted');
  }
}
