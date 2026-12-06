// project imports
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:global_login/authentication.dart';
import 'package:global_login/firebase_options.dart';
import 'package:global_login/home.dart';
import 'package:global_login/login.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize();

  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthRepository(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Global Login', home: RootGate());
  }
}

class RootGate extends StatelessWidget {
  const RootGate({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepo = context.watch<AuthRepository>();

    if (authRepo.user == null) {
      return const LoginPage();
    }
    return const HomePage();
  }
}
