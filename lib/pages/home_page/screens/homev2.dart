import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// ---------------- BOTTOM NAV BAR ADDED HERE ----------------
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: 0,
        onTap: (index) {
          print("Tapped: $index");
        },
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 5),

                /// --------------------- TOP BAR ---------------------
                _buildLocationHeader(),

                const SizedBox(height: 20),

                /// --------------------- SEARCH BOX ------------------
                _buildSearchBox(),

                const SizedBox(height: 20),

                /// --------------------- CATEGORY LIST ---------------
                _buildCategoryList(),

                const SizedBox(height: 20),

                /// --------------------- FEATURED PROPERTIES ----------
                sectionHeader("Featured Property"),
                const SizedBox(height: 10),
                SizedBox(
                  height: 220,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    children: [
                      propertyCard(
                        title: "The Lakefront Estate",
                        location: "Lake Geneva, Switzerland",
                        price: "\$1,320",
                        img: "assets/images/h3.jpeg",
                      ),
                      propertyCard(
                        title: "The Emerald House",
                        location: "Beverly Hills, California",
                        price: "\$2,500",
                        img: "assets/images/h2.jpeg",
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                /// --------------------- RECOMMENDATION --------------
                sectionHeader("Our Recommendation"),
                const SizedBox(height: 10),
                recommendationCard(),

                const SizedBox(height: 25),

                /// --------------------- NEWS ------------------------
                sectionHeader("Latest Property News"),
                const SizedBox(height: 10),
                SizedBox(
                  height: 180,

                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    children: [
                      newsCard(
                        title:
                            "'Incredible': Awe-inspiring bayside home ticks every box",
                        time: "3 mins read",
                        img: "assets/images/h5.jpeg",
                      ),
                      newsCard(
                        title:
                            "‘Old Labor Club’ warehouse set to smash suburb record",
                        time: "3 mins read",
                        img: "assets/images/h4.png",
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------
  //                    REUSABLE WIDGETS BELOW
  // ---------------------------------------------------------------

  Widget _buildLocationHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Your Location",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            SizedBox(height: 2),
            Row(
              children: [
                Icon(Icons.location_on, size: 18, color: Colors.green),
                SizedBox(width: 4),
                Text(
                  "Chicago, New York",
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ],
        ),

        /// Notification Icon
        Container(
          height: 38,
          width: 38,
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.notifications, color: Colors.green),
        ),
      ],
    );
  }

  Widget _buildSearchBox() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(25),
      ),
      child: const Row(
        children: [
          Icon(Icons.search, color: Colors.grey),
          SizedBox(width: 10),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search apartment, hotel, etc.",
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryList() {
    final categories = ["Popular", "Houses", "Apartment", "Villa", "Land"];

    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          return categoryChip(text: categories[index], active: index == 0);
        },
      ),
    );
  }

  Widget categoryChip({required String text, required bool active}) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: active ? Colors.green.shade100 : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: active ? Colors.green.shade700 : Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget sectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
        const Text("See All", style: TextStyle(color: Colors.green)),
      ],
    );
  }

  Widget propertyCard({
    required String title,
    required String location,
    required String price,
    required String img,
  }) {
    return Container(
      width: 250,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              height: 110,
              color: Colors.grey.shade300,
              child: Image.asset(img, fit: BoxFit.cover),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),

          Row(
            children: [
              const Icon(Icons.place, size: 16, color: Colors.grey),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  location,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ),
            ],
          ),

          const SizedBox(height: 4),
          Text(
            "$price / month",
            style: const TextStyle(
              fontSize: 15,
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Row(
            children: const [
              Icon(Icons.bed, size: 16, color: Colors.grey),
              SizedBox(width: 4),
              Text("6 Beds"),
              SizedBox(width: 12),
              Icon(Icons.bathtub, size: 16, color: Colors.grey),
              SizedBox(width: 4),
              Text("6 Baths"),
            ],
          ),
        ],
      ),
    );
  }

  Widget recommendationCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Container(
              height: 190,
              width: 400,

              color: Colors.grey.shade300,
              child: Image.asset("assets/images/h1.jpeg", fit: BoxFit.cover),
            ),
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Boulevard Hotel",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
              Text(
                "\$1,320 / month",
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          Row(
            children: const [
              Icon(Icons.star, color: Color(0xffFFBE4C)),
              Text("4.5", style: TextStyle(fontSize: 17)),
              Text("(423 Reviews)", style: TextStyle(fontSize: 12)),
            ],
          ),

          Row(
            children: const [
              Icon(Icons.location_pin, color: Color(0xFF818898)),
              Text("Bandung, West Java", style: TextStyle(fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget newsCard({
    required String title,
    required String time,
    required String img,
  }) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Container(
              height: 105,
              color: Colors.grey.shade300,
              child: Image.asset(img, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 8),

          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),

          const SizedBox(height: 4),

          Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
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
    return Container(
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
          _navItem(index: 1, icon: Icons.explore_outlined, label: "Explore"),
          _navItem(index: 2, icon: Icons.location_city, label: "Property"),
          _navItem(index: 3, icon: Icons.message_outlined, label: "Messages"),
          _navItem(index: 4, icon: Icons.person_outline, label: "Profile"),
        ],
      ),
    );
  }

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
