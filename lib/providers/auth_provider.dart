import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/entities/users.dart';

class AuthState {
  final List<User> users;
  final User? currentUser;

  const AuthState({this.users = const [], this.currentUser});

  AuthState copyWith({
    List<User>? users,
    User? currentUser,
    bool clearUser = false,
  }) {
    return AuthState(
      users: users ?? this.users,
      currentUser: clearUser ? null : (currentUser ?? this.currentUser),
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  /// Devuelve null si el registro fue exitoso, o un mensaje de error.
  String? register({
    required String nombre,
    required String email,
    required String password,
    required String confirmPassword,
  }) {
    if (nombre.trim().isEmpty || email.trim().isEmpty || password.isEmpty) {
      return "Todos los campos son obligatorios.";
    }
    if (!email.contains("@") || !email.contains(".")) {
      return "Ingresá un email válido.";
    }
    if (password.length < 6) {
      return "La contraseña debe tener al menos 6 caracteres.";
    }
    if (password != confirmPassword) {
      return "Las contraseñas no coinciden.";
    }
    final existe = state.users.any(
      (u) => u.email.toLowerCase() == email.trim().toLowerCase(),
    );
    if (existe) {
      return "Ya existe un usuario registrado con ese email.";
    }

    final nuevoUsuario = User(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      nombre: nombre.trim(),
      email: email.trim(),
      password: password,
    );

    state = state.copyWith(users: [...state.users, nuevoUsuario]);
    return null;
  }

  /// Devuelve null si el login fue exitoso, o un mensaje de error.
  String? login({required String email, required String password}) {
    if (email.trim().isEmpty || password.isEmpty) {
      return "Ingresá email y contraseña.";
    }

    User? encontrado;
    for (final u in state.users) {
      if (u.email.toLowerCase() == email.trim().toLowerCase() &&
          u.password == password) {
        encontrado = u;
        break;
      }
    }

    if (encontrado == null) {
      return "Email o contraseña incorrectos.";
    }

    state = state.copyWith(currentUser: encontrado);
    return null;
  }

  void logout() {
    state = state.copyWith(clearUser: true);
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
