import 'package:flutter/material.dart';

class PaymentAcctt extends StatelessWidget {
  const PaymentAcctt({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ---------------- APP BAR ----------------
      appBar: AppBar(
        title: const Text(
          "Payment Account",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      // ---------------- BODY ----------------
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            children: [
              const SizedBox(height: 40),

              _authButton(
                icon: "assets/icons/applepay.png",
                text: "Apple Pay",
                onTap: () {},
              ),

              const SizedBox(height: 15),

              _authButton(
                icon: "assets/icons/googlepay.WEBP",
                text: "Google Pay",
                onTap: () {},
              ),

              const SizedBox(height: 15),

              _authButton(
                icon: "assets/icons/paypal.png",
                text: "PayPal",
                onTap: () {},
              ),

              const SizedBox(height: 120), // space above bottom button
            ],
          ),
        ),
      ),

      // ---------------- FIXED BOTTOM BUTTON ----------------
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: SizedBox(
          height: 55,
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF108244),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () {
              debugPrint("Add New Card clicked");
            },
            child: const Text(
              "Add New Card",
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ---------------- REUSABLE PAYMENT BUTTON ----------------
  Widget _authButton({
    required String icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        height: 55,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            const SizedBox(width: 15),
            Image.asset(icon, height: 24),
            const SizedBox(width: 15),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
          ],
        ),
      ),
    );
  }
}
