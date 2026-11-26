import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/entities/users.dart';

final authProvider = StreamProvider<Usuario?>((ref) {
  final auth = FirebaseAuth.instance;
  final firestore = FirebaseFirestore.instance;

  return auth.authStateChanges().asyncExpand((firebaseUser) {
    if (firebaseUser == null) {
      return Stream.value(null);
    }

    return firestore
        .collection('users')
        .doc(firebaseUser.uid)
        .snapshots()
        .map((doc) {
      if (doc.exists && doc.data() != null) {
        return Usuario.fromFirestore(doc);
      }

      return Usuario(
        id: firebaseUser.uid,
        nombre: firebaseUser.displayName ?? 'Usuario',
        email: firebaseUser.email ?? '',
      );
    });
  });
});

final authControllerProvider = Provider<AuthController>((ref) {
  return AuthController(
    FirebaseAuth.instance,
    FirebaseFirestore.instance,
  );
});

class AuthController {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AuthController(this._auth, this._firestore);

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return _traducirError(e.code);
    } catch (_) {
      return 'Ocurrió un error inesperado al iniciar sesión.';
    }
  }

  Future<String?> register({
    required String nombre,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = credential.user;
      if (user != null) {
        await user.updateDisplayName(nombre.trim());

        final nuevoUsuario = Usuario(
          id: user.uid,
          nombre: nombre.trim(),
          email: email.trim(),
        );

        await _firestore
            .collection('users')
            .doc(user.uid)
            .set(nuevoUsuario.toFirestore());
      }
      return null;
    } on FirebaseAuthException catch (e) {
      return _traducirError(e.code);
    } catch (_) {
      return 'Ocurrió un error inesperado al registrarte.';
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  String _traducirError(String code) {
    switch (code) {
      case 'invalid-email':
        return 'El correo electrónico no es válido.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Correo o contraseña incorrectos.';
      case 'email-already-in-use':
        return 'Ya existe una cuenta con ese correo.';
      case 'weak-password':
        return 'La contraseña debe tener al menos 6 caracteres.';
      case 'too-many-requests':
        return 'Demasiados intentos. Probá de nuevo en unos minutos.';
      default:
        return 'Error de autenticación ($code).';
    }
  }
}