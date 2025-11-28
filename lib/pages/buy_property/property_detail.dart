import 'package:flutter/material.dart';

class PropertyDetail extends StatefulWidget {
  const PropertyDetail({super.key});

  @override
  State<PropertyDetail> createState() => _PropertyDetailState();
}

class _PropertyDetailState extends State<PropertyDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBody: true,
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 5),

                // ---------------- IMAGE + BUTTONS (STACK)
                Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 250,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          "assets/images/h3.jpeg",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    // BACK BUTTON
                    Positioned(
                      top: 50,
                      left: 10,
                      child: CircleAvatar(
                        backgroundColor: const Color.fromARGB(
                          255,
                          221,
                          203,
                          203,
                        ).withOpacity(0.5),
                        child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    // SHARE BUTTON
                    Positioned(
                      top: 50,
                      right: 10,
                      child: CircleAvatar(
                        backgroundColor: const Color.fromARGB(
                          255,
                          201,
                          191,
                          191,
                        ).withOpacity(0.5),
                        child: IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.share, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // ---------------- APARTMENT + RATING ROW
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Apartment",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),

                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.yellow, size: 22),
                        const SizedBox(width: 5),

                        Text(
                          "4.5 ",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        const Text(
                          "(232 reviews)",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // -----------------------------------------------------------
                // 🔵 ADDING THE NEW PART BELOW
                // -----------------------------------------------------------

                // ---------------- NAME
                Text(
                  "Tony Starks, Dream Mansion",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 5),

                // ---------------- ADDRESS
                Text(
                  "1335 6th Ave, New York, NY",
                  style: const TextStyle(fontSize: 15, color: Colors.black54),
                ),

                const SizedBox(height: 15),

                // ---------------- BED / BATH / SQFT ROW
                Row(
                  children: [
                    // 🛏 BED
                    Row(
                      children: const [
                        Icon(Icons.bed, size: 20),
                        SizedBox(width: 5),
                        Text(
                          "3 Bed",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(width: 25),

                    // 🛁 BATH
                    Row(
                      children: const [
                        Icon(Icons.bathtub, size: 20),
                        SizedBox(width: 5),
                        Text(
                          "1 Bath",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(width: 25),

                    // 🔳 SQFT
                    Row(
                      children: const [
                        Icon(Icons.crop_square, size: 20),
                        SizedBox(width: 5),
                        Text(
                          "1,945 sqft",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // -----------------------------------------------------------
                // 🔵 END OF NEW PART
                // -----------------------------------------------------------
              ],
            ),
          ),
        ),
      ),
    );
  }
}
