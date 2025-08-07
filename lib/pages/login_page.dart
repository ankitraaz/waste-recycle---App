import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:waste_recycle/pages/home_page.dart';
import 'package:waste_recycle/services/auth.dart';
import 'package:waste_recycle/services/widget_support.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: SizedBox(
                  height: 300,
                  width: MediaQuery.of(context).size.width,
                  child: SvgPicture.asset(
                    'assets/images/lih.svg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20.0),
              Image.asset(
                'assets/images/recycle.png',
                height: 120,
                width: 120,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 20.0),
              Text(
                'Reduce. Reuse. Recycle.',
                style: AppWidget.headlinetextstyle(25.0),
              ),
              Text('Repeat!', style: AppWidget.greentextstyle(32)),
              const SizedBox(height: 60.0),
              Text(
                'Every item you recycle\nmakes a difference',
                style: AppWidget.normaltextstyle(20.0),
                textAlign: TextAlign.center,
              ),
              Text('Get Started', style: AppWidget.greentextstyle(25.0)),
              const SizedBox(height: 30.0),
              GestureDetector(
                onTap: () async {
                  final userInfo = await signInWithGoogle();

                  if (userInfo != null) {
                    if (!mounted) return;
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const HomePage()),
                    );
                  } else {
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Google Sign-In Failed')),
                    );
                  }
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 40.0),
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(60.0),
                        ),
                        child: Image.asset(
                          'assets/images/google.png',
                          height: 50,
                          width: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 20.0),
                      Text(
                        'Sign in with Google',
                        style: AppWidget.whitetextstyle(25.0),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
