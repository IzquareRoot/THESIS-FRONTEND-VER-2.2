import 'package:flutter/material.dart';
import '../utils/glass_card.dart';
import 'signup_page.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailCtl = TextEditingController();
  final passwordCtl = TextEditingController();

  @override
  void dispose() {
    emailCtl.dispose();
    passwordCtl.dispose();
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
              end: Alignment.bottomRight),
        ),
        alignment: Alignment.center,
        child: Center(
          child: SingleChildScrollView(
            child: GlassCard(
              radius: 32,
              padding: const EdgeInsets.symmetric(vertical: 38, horizontal: 26),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset("assets/spendle_logo.png", height: 78),
                  const SizedBox(height: 16),
                  const Text("Spendle",
                      style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 32,
                          color: Colors.white)),
                  const SizedBox(height: 7),
                  const Text("Track and tackle, never a shackle.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, color: Colors.white70)),
                  const SizedBox(height: 32),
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
                            BorderSide(color: cs.primary.withOpacity(0.30)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(color: cs.primary, width: 1.6),
                      ),
                    ),
                  ),
                  const SizedBox(height: 19),
                  TextField(
                    controller: passwordCtl,
                    obscureText: true,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock_outline_rounded,
                          color: Colors.white70),
                      hintText: "Password",
                      hintStyle: const TextStyle(color: Colors.white54),
                      fillColor: Colors.white.withOpacity(0.11),
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide:
                            BorderSide(color: cs.secondary.withOpacity(0.30)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(color: cs.secondary, width: 1.3),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // implement your sign-in logic, then:
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const HomePage()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: cs.primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22)),
                        elevation: 6,
                      ),
                      child: const Text(
                        'Login',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 19),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SignUpPage()));
                    },
                    child: RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: "DON'T HAVE AN ACCOUNT? ",
                            style:
                                TextStyle(color: Colors.white54, fontSize: 15),
                          ),
                          TextSpan(
                            text: "Signup",
                            style: TextStyle(
                                color: Color(0xFF31E1FA),
                                fontWeight: FontWeight.bold,
                                fontSize: 15),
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
      ),
    );
  }
}
