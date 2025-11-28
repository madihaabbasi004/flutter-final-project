import 'package:flutter/material.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width; // FIXED: width declared

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,

        leading: Container(
          margin: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            color: Color(0xffF2F3F5),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),

        title: const Text(
          "About App",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 25),

            // ---------------- APP LOGO + VERSION ----------------
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // logo
                Image.asset('assets/icons/t.jpeg', height: width * 0.10),

                const SizedBox(height: 5),

                // version text
                const Text(
                  "Luxeyline v1.53.0",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ],
            ),

            const SizedBox(height: 35),

            // ---------------- MENU LIST ----------------
            _buildMenuTile("Developer"),
            _divider(),

            _buildMenuTile("Partner"),
            _divider(),

            _buildMenuTile("Accessibility"),
            _divider(),

            _buildMenuTile("Terms of Use"),
            _divider(),

            _buildMenuTile("Feedback"),
            _divider(),

            _buildMenuTile("Rate us"),
            _divider(),

            _buildMenuTile("Visit Our Website"),
            _divider(),

            _buildMenuTile("Follow us On Social Media"),
          ],
        ),
      ),
    );
  }

  // --------------------- WIDGET: TILE ROW ---------------------
  static Widget _buildMenuTile(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
          ),
          const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
        ],
      ),
    );
  }

  // --------------------- DIVIDER ---------------------
  static Widget _divider() {
    return Container(
      height: 1,
      color: Colors.grey.shade300,
      margin: const EdgeInsets.only(bottom: 5),
    );
  }
}
