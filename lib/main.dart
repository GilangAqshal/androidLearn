import 'package:flutter/material.dart';

import 'helpers/user_info.dart';
import 'ui/beranda.dart';
import 'ui/login.dart';

Future<void> main() async {
  // Wajib dipanggil sebelum memakai plugin (shared_preferences) di main().
  WidgetsFlutterBinding.ensureInitialized();
  final String? token = await UserInfo().getToken();
  runApp(MyApp(sudahLogin: token != null));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.sudahLogin = false});

  final bool sudahLogin;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Klinik APP',
      debugShowCheckedModeBanner: false,
      home: sudahLogin ? const Beranda() : const Login(),
    );
  }
}
