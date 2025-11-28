import 'package:flutter/material.dart';

/// ================== PROFILE SCREEN ==================
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBody: true,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header Profile
                Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundImage: AssetImage("assets/images/lady.jpg"),
                    ),
                    const SizedBox(width: 16),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Madiha Abbasi",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "madihaabbasi004@gmail.com",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                const Text(
                  "Personal Info",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),

                const SizedBox(height: 12),
                _buildTile(Icons.person_outline, "Personal Data"),
                _buildTile(Icons.credit_card_outlined, "Payment Account"),
                _buildTile(Icons.shield_outlined, "Account Security"),

                const SizedBox(height: 25),

                const Text(
                  "General",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 12),

                _buildTile(Icons.language_outlined, "Language"),
                _buildTile(Icons.notifications_none, "Push Notification"),
                _buildTileWithTrailing(
                  Icons.delete_outline,
                  "Clear Cache",
                  "88 MB",
                ),

                const SizedBox(height: 25),

                const Text(
                  "About",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 12),

                _buildTile(Icons.help_outline, "Help Center"),
                _buildTile(Icons.lock_outline, "Privacy & Policy"),
                _buildTile(Icons.info_outline, "About App"),
                _buildTile(Icons.rule_outlined, "Term & Condition"),

                const SizedBox(height: 100), // space for nav bar
              ],
            ),
          ),
        ),
      ),

      /// ---------------- CUSTOM BOTTOM NAVIGATION BAR ----------------
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: 3, // PROFILE is selected
        onTap: (index) {
          // handle navigation here
        },
      ),
    );
  }

  Widget _buildTile(IconData icon, String label) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(label),
      trailing: const Icon(Icons.arrow_forward_ios, size: 18),
    );
  }

  Widget _buildTileWithTrailing(IconData icon, String label, String value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(label),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(value, style: const TextStyle(color: Colors.grey)),
          const SizedBox(width: 6),
          const Icon(Icons.arrow_forward_ios, size: 18),
        ],
      ),
    );
  }
}

/// ================== CUSTOM BOTTOM NAV BAR ==================
class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        // Background Bar
        Container(
          height: 70,
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, -3),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _navItem(index: 0, icon: Icons.home_outlined, label: "Home"),

              _navItem(
                index: 1,
                icon: Icons.explore_outlined,
                label: "Explore",
              ),

              _navItem(index: 2, icon: Icons.location_city, label: "Property"),
              _navItem(
                index: 3,
                icon: Icons.message_outlined,
                label: "Messages",
              ),
              const SizedBox(width: 70), // Space for center button

              _navItem(index: 4, icon: Icons.person_outline, label: "Profile"),
            ],
          ),
        ),
      ],
    );
  }

  // Reusable nav item
  Widget _navItem({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final isSelected = index == selectedIndex;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected ? const Color(0xFF0A7C3B) : Colors.grey,
            size: 26,
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? const Color(0xFF0A7C3B) : Colors.grey,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
