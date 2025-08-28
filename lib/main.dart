import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reddit_clone/firebase_options.dart';
import 'package:reddit_clone/theme/feautures/auth/screens/login_screen.dart';
import 'package:reddit_clone/theme/pallete.dart';

// const clientId =
//     '248214942910-82rh0mqb4fucm8d9rkgc3cq2d375rgpb.apps.googleusercontent.com';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reddit clone',
      theme: Pallete.darkModeAppTheme,
      home: LoginScreen(),
    );
  }
}
