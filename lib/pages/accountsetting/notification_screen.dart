import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool notifications = true;
  bool sound = false;
  bool vibrate = false;
  bool specialOffers = false;
  bool payments = false;
  bool cashback = false;
  bool appUpdates = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: Container(
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        centerTitle: true,
        title: const Text(
          "Notifications",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Push Notifications",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 20),

              _buildSwitchTile("Notifications", notifications, (v) {
                setState(() => notifications = v);
              }),

              _divider(),

              _buildSwitchTile("Sound", sound, (v) {
                setState(() => sound = v);
              }),

              _divider(),

              _buildSwitchTile("Vibrate", vibrate, (v) {
                setState(() => vibrate = v);
              }),

              _divider(),

              _buildSwitchTile("Special Offers", specialOffers, (v) {
                setState(() => specialOffers = v);
              }),

              _divider(),

              _buildSwitchTile("Payments", payments, (v) {
                setState(() => payments = v);
              }),

              _divider(),

              _buildSwitchTile("Cashback", cashback, (v) {
                setState(() => cashback = v);
              }),

              _divider(),

              _buildSwitchTile("App Updates", appUpdates, (v) {
                setState(() => appUpdates = v);
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchTile(String title, bool value, Function(bool) onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16, color: Colors.black)),
        Switch(value: value, onChanged: onChanged, activeColor: Colors.green),
      ],
    );
  }

  Widget _divider() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      height: 1,
      color: Colors.grey.shade300,
    );
  }
}
