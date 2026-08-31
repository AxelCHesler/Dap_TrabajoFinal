import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_application_1/providers/auth_provider.dart';

class InicioScreen extends ConsumerStatefulWidget {
  const InicioScreen({super.key});

  @override
  ConsumerState<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends ConsumerState<InicioScreen> {
  final _formKey = GlobalKey<FormState>();
  final nombreController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final confirmPassController = TextEditingController();

  @override
  void dispose() {
    nombreController.dispose();
    emailController.dispose();
    passController.dispose();
    confirmPassController.dispose();
    super.dispose();
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: nombreController,
                decoration: const InputDecoration(
                  icon: Icon(Icons.badge),
                  labelText: "Nombre",
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? "Campo obligatorio"
                    : null,
              ),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                  icon: Icon(Icons.email),
                  labelText: "Email",
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? "Campo obligatorio"
                    : null,
              ),
              TextFormField(
                controller: passController,
                decoration: const InputDecoration(
                  icon: Icon(Icons.lock),
                  labelText: "Contraseña",
                ),
                obscureText: true,
                validator: (v) =>
                    (v == null || v.isEmpty) ? "Campo obligatorio" : null,
              ),
              TextFormField(
                controller: confirmPassController,
                decoration: const InputDecoration(
                  icon: Icon(Icons.lock_outline),
                  labelText: "Confirmar contraseña",
                ),
                obscureText: true,
                validator: (v) =>
                    (v == null || v.isEmpty) ? "Campo obligatorio" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;

                  final error = ref
                      .read(authProvider.notifier)
                      .register(
                        nombre: nombreController.text,
                        email: emailController.text,
                        password: passController.text,
                        confirmPassword: confirmPassController.text,
                      );

                  if (error != null) {
                    _showSnack(error);
                    return;
                  }

                  _showSnack("Usuario registrado correctamente");
                  context.go("/login");
                },
                child: const Text("Registrarme"),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () => context.go("/login"),
                child: const Text("Ya tengo cuenta, iniciar sesión"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
