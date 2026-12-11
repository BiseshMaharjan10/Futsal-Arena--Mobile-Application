import 'dart:async';

import 'package:futsal_arena/pages/onboarding_1_page.dart';
import 'package:material_ui/material_ui.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingPage()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            Center(
              child: Image.asset(
                "assets/images/futsa_arena_logo.png",
                width: 300,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(
              width: 16,
            ),
            const Text(
              "STEP INTO THE ARENA",
              style: TextStyle(
                color: Color.fromARGB(255, 6, 65, 8),
                fontSize: 11,
                letterSpacing: 2.4,
                fontWeight: FontWeight.w400,
              ),
            ),
            const Spacer(),
            const SizedBox(
              height: 14,
            ),
            const SizedBox(
              height: 40,
            ),
          ],
        ),
      ),
    );
  }
}
