import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:waste_recycle/provider/provider_onboarding.dart';
import 'package:waste_recycle/services/widget_support.dart';

import 'package:waste_recycle/main.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const SizedBox(height: 50),
          Image.asset("assets/images/recycle.png"),
          const SizedBox(height: 50.0),
          Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Text(
              "Recycle Your Waste products!",
              style: AppWidget.headlinetextstyle(32.0),
            ),
          ),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Text(
              'Easily collect household waste and generate less waste',
              style: AppWidget.normaltextstyle(20),
            ),
          ),
          const SizedBox(height: 80),
          GestureDetector(
            onTap: () async {
              await Provider.of<OnboardingProvider>(
                context,
                listen: false,
              ).completeOnboarding();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const AuthStateWrapper()),
              );
            },
            child: Material(
              elevation: 3.0,
              borderRadius: BorderRadius.circular(40),
              child: Container(
                height: 70,
                width: MediaQuery.of(context).size.width / 1.5,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Center(
                  child: Text(
                    "Get Started",
                    style: AppWidget.whitetextstyle(24.0),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
