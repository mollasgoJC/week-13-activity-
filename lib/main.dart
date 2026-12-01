import 'package:flutter/material.dart';

void main() => runApp(const JajoApp());

const darkTeal = Color(0xFF002D2B);
const lightBlue = Color(0xFFAAD9E8);
const pagePink = Color(0xFFF6E9E8);

class JajoApp extends StatelessWidget {
  const JajoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'J.A.JO Login',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: pagePink,
      ),
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              children: [
                Container(
                  width: double.infinity,
                  height: constraints.maxHeight * 0.27,
                  color: darkTeal,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.only(top: 20),
                  child: const Text(
                    'Welcome',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(28, 22, 28, 18),
                    decoration: const BoxDecoration(
                      color: lightBlue,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(48),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Container(
                              width: 190,
                              height: 28,
                              decoration: BoxDecoration(
                                color: const Color(0xFFEFFFFF),
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                          const SizedBox(height: 34),
                          const Text(
                            'Username Or Email',
                            style: TextStyle(
                              color: darkTeal,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const StaticInputField(
                            hintText: 'example@example.com',
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            'Password',
                            style: TextStyle(
                              color: darkTeal,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const StaticInputField(
                            hintText: '••••••••••',
                            showEye: true,
                          ),
                          const SizedBox(height: 54),
                          Center(
                            child: Container(
                              width: 180,
                              height: 46,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: darkTeal,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: const Text(
                                'Log In',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Center(
                            child: Text(
                              'Forgot Password?',
                              style: TextStyle(
                                color: darkTeal,
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                          const Center(
                            child: Text(
                              'Sign Up',
                              style: TextStyle(
                                color: darkTeal,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(height: 86),
                          const Center(
                            child: Text.rich(
                              TextSpan(
                                style: TextStyle(
                                  color: Color(0xFF456D70),
                                  fontSize: 10,
                                ),
                                children: [
                                  TextSpan(text: "Don't have an account? "),
                                  TextSpan(
                                    text: 'Sign Up',
                                    style: TextStyle(
                                      color: Color(0xFF2D91B2),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class StaticInputField extends StatelessWidget {
  final String hintText;
  final bool showEye;

  const StaticInputField({
    super.key,
    required this.hintText,
    this.showEye = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              hintText,
              style: TextStyle(
                color:
                    showEye ? const Color(0xFF9AAEAD) : const Color(0xFF899394),
                fontSize: 12,
                letterSpacing: showEye ? 2 : 0,
              ),
            ),
          ),
          if (showEye)
            const Icon(
              Icons.visibility_outlined,
              color: darkTeal,
              size: 17,
            ),
        ],
      ),
    );
  }
}
