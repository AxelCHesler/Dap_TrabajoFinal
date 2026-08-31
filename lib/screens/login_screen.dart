import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_application_1/providers/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    super.dispose();
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Iniciar sesión")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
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
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;

                  final error = ref
                      .read(authProvider.notifier)
                      .login(
                        email: emailController.text,
                        password: passController.text,
                      );

                  if (error != null) {
                    _showSnack(error);
                    return;
                  }

                  context.go("/products");
                },
                child: const Text("Ingresar"),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () => context.go("/inicio"),
                child: const Text("Crear una cuenta nueva"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
