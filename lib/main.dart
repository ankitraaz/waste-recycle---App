import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import 'package:waste_recycle/pages/login_page.dart';
import 'package:waste_recycle/pages/home_page.dart';
import 'package:waste_recycle/pages/onboarding_page.dart';
import 'package:waste_recycle/firebase_options.dart';
import 'package:waste_recycle/provider/provider_onboarding.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final onboardingProvider = OnboardingProvider();
  await onboardingProvider.loadOnboardingStatus();

  runApp(
    ChangeNotifierProvider.value(
      value: onboardingProvider,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Waste Recycle App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: Consumer<OnboardingProvider>(
        builder: (context, onboardingProvider, _) {
          if (onboardingProvider.isFirstTime) {
            return const OnboardingPage();
          } else {
            return const AuthStateWrapper();
          }
        },
      ),
    );
  }
}

class AuthStateWrapper extends StatelessWidget {
  const AuthStateWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasData) {
          return const HomePage();
        } else {
          return const LoginPage();
        }
      },
    );
  }
}
