import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'screens_login.dart';
import 'screens_shell.dart';
import 'state.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(statusBarColor: Colors.transparent, statusBarIconBrightness: Brightness.light, systemNavigationBarColor: K.bg));
  final state = AdminState();
  runApp(ChangeNotifierProvider.value(value: state, child: const AdminApp())); // draw at once, then sign in
  await state.boot();
}

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Kibo Admin',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(),
        home: Consumer<AdminState>(builder: (_, s, __) {
          if (!s.ready) return const Scaffold(backgroundColor: K.bg, body: Center(child: CircularProgressIndicator(color: K.lime)));
          return s.signedIn ? const AdminShell() : const LoginScreen();
        }),
      );
}
