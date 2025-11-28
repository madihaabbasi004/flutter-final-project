import 'package:flutter/material.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              // --- Logo ---
              Center(
                child: Image.asset(
                  'assets/icons/t.jpeg', // replace with your asset
                  height: 70,
                ),
              ),

              const SizedBox(height: 20),

              // --- Title ---
              const Text(
                "Get Started",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              // --- Subtitle ---
              const Text(
                "Welcome! Let's dive in into account.",
                style: TextStyle(fontSize: 15, color: Colors.grey),
              ),

              const SizedBox(height: 35),

              // --- Sign in Buttons ---
              _authButton(
                icon: "assets/icons/gg.jpeg",
                text: "Sign in with Google",
                onTap: () {
                  Navigator.pushNamed(context, '/home'); // Add your home route
                },
              ),

              const SizedBox(height: 15),

              _authButton(
                icon: "assets/icons/app.jpeg",
                text: "Sign in with Apple",
                onTap: () {
                  Navigator.pushNamed(context, '/home');
                },
              ),

              const SizedBox(height: 15),

              _authButton(
                icon: "assets/icons/f.jpeg",
                text: "Sign in with Facebook",
                onTap: () {
                  Navigator.pushNamed(context, '/home');
                },
              ),

              const SizedBox(height: 30),

              // --- Divider with text ---
              Row(
                children: [
                  Expanded(
                    child: Divider(color: Colors.grey.shade300, thickness: 1),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "Or continue with",
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ),
                  Expanded(
                    child: Divider(color: Colors.grey.shade300, thickness: 1),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // --- Email Sign-in Button ---
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF108244),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/home',
                    ); // Email sign-in navigation
                  },
                  child: const Text(
                    "Sign in with Email",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              const Spacer(),

              // --- Footer text ---
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don’t have an account? ",
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/signup',
                        ); // Sign up route
                      },
                      child: const Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Color(0xFF108244),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Reusable Auth Button ---
  Widget _authButton({
    required String icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            const SizedBox(width: 15),
            Image.asset(icon, height: 24),
            const SizedBox(width: 15),
            Text(text, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
