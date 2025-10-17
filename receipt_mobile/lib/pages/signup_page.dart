import 'package:flutter/material.dart';
import '../utils/glass_card.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({Key? key}) : super(key: key);

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final emailCtl = TextEditingController();
  final pwCtl = TextEditingController();
  final confirmPwCtl = TextEditingController();

  @override
  void dispose() {
    emailCtl.dispose();
    pwCtl.dispose();
    confirmPwCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF24243E), Color(0xFF16181E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: GlassCard(
              radius: 32,
              padding: const EdgeInsets.symmetric(vertical: 38, horizontal: 26),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset("assets/spendle_logo.png", height: 72),
                  const SizedBox(height: 22),
                  const Text(
                    "Create Account",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        color: Colors.white),
                  ),
                  const SizedBox(height: 23),
                  TextField(
                    controller: emailCtl,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.email_outlined,
                          color: Colors.white70),
                      hintText: "Email",
                      hintStyle: const TextStyle(color: Colors.white54),
                      fillColor: Colors.white.withOpacity(0.11),
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide:
                            BorderSide(color: cs.primary.withOpacity(0.35)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(color: cs.primary, width: 1.7),
                      ),
                    ),
                  ),
                  const SizedBox(height: 19),
                  TextField(
                    controller: pwCtl,
                    obscureText: true,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      prefixIcon:
                          const Icon(Icons.lock_outline, color: Colors.white70),
                      hintText: "Password",
                      hintStyle: const TextStyle(color: Colors.white54),
                      fillColor: Colors.white.withOpacity(0.11),
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide:
                            BorderSide(color: cs.secondary.withOpacity(0.35)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(color: cs.secondary, width: 1.4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 19),
                  TextField(
                    controller: confirmPwCtl,
                    obscureText: true,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      prefixIcon:
                          const Icon(Icons.lock_outline, color: Colors.white70),
                      hintText: "Confirm Password",
                      hintStyle: const TextStyle(color: Colors.white54),
                      fillColor: Colors.white.withOpacity(0.11),
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide:
                            BorderSide(color: cs.secondary.withOpacity(0.35)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(color: cs.secondary, width: 1.4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 26),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // sign up logic
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: cs.primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(19)),
                        elevation: 6,
                      ),
                      child: const Text(
                        'Create Account',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 19),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
