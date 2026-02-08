import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationsScreen extends StatelessWidget {
  final List<Map<String, String>> notifications = [
    {
      'title': 'Order Delivered!',
      'body': 'Your order #5521 has been delivered. Enjoy your meal!',
      'time': '5 min ago',
      'icon': 'check_circle'
    },
    {
      'title': '50% OFF Flash Sale',
      'body': 'Use code FLASH50 for 50% discount on all pizza items today.',
      'time': '1 hour ago',
      'icon': 'local_offer'
    },
    {
      'title': 'New Restaurant Opening',
      'body': 'A new branch of Foodies is opening in your area soon!',
      'time': '3 hours ago',
      'icon': 'store'
    },
    {
      'title': 'Point Earned!',
      'body': 'You just earned 150 loyalty points from your last order.',
      'time': '2 days ago',
      'icon': 'stars'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: Icon(Icons.arrow_back, color: Colors.black), onPressed: () => Navigator.pop(context)),
        title: Text("Notifications", style: GoogleFonts.outfit(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(20),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notify = notifications[index];
          return Container(
            margin: EdgeInsets.only(bottom: 15),
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: index == 0 ? Colors.orange[50] : Colors.grey[50],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: Icon(
                    notify['icon'] == 'check_circle' ? Icons.check_circle :
                    notify['icon'] == 'local_offer' ? Icons.local_offer :
                    notify['icon'] == 'store' ? Icons.store : Icons.stars,
                    color: Colors.orange,
                  ),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(notify['title']!, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16)),
                      SizedBox(height: 5),
                      Text(notify['body']!, style: GoogleFonts.outfit(color: Colors.grey[600], fontSize: 13)),
                      SizedBox(height: 5),
                      Text(notify['time']!, style: GoogleFonts.outfit(color: Colors.grey[400], fontSize: 11)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
