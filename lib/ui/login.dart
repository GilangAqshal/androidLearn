import 'package:flutter/material.dart';

import '../service/login_service.dart';
import 'beranda.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _sedangProses = false;

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const Text(
                      'Login Admin',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 50),
                    _usernameTextField(),
                    const SizedBox(height: 20),
                    _passwordTextField(),
                    const SizedBox(height: 40),
                    _tombolLogin(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _usernameTextField() {
    return TextFormField(
      controller: _usernameCtrl,
      decoration: const InputDecoration(labelText: 'Username'),
      textInputAction: TextInputAction.next,
      validator: (value) =>
          value == null || value.trim().isEmpty ? 'Username wajib diisi' : null,
    );
  }

  Widget _passwordTextField() {
    return TextFormField(
      controller: _passwordCtrl,
      decoration: const InputDecoration(labelText: 'Password'),
      obscureText: true,
      validator: (value) =>
          value == null || value.isEmpty ? 'Password wajib diisi' : null,
    );
  }

  Widget _tombolLogin() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _sedangProses ? null : _login,
        child: Text(_sedangProses ? 'Memproses...' : 'Login'),
      ),
    );
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _sedangProses = true;
    });

    final bool berhasil = await LoginService().login(
      _usernameCtrl.text.trim(),
      _passwordCtrl.text,
    );
    if (!mounted) return;

    if (berhasil) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(builder: (context) => const Beranda()),
      );
      return;
    }

    setState(() {
      _sedangProses = false;
    });
    _tampilkanLoginGagal();
  }

  void _tampilkanLoginGagal() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        content: const Text('Username atau Password Tidak Valid'),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
