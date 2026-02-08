import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/cart.dart';
import '../models/food.dart';

class OrderHistoryScreen extends StatelessWidget {
  final List<Map<String, dynamic>> orders = [
    {
      'id': '#5521',
      'date': 'Oct 24, 2023',
      'amount': '\$45.00',
      'status': 'Delivered',
      'items': ['Margherita Pizza', 'Coke'],
    },
    {
      'id': '#5518',
      'date': 'Oct 20, 2023',
      'amount': '\$12.50',
      'status': 'Cancelled',
      'items': ['Double Burger'],
    },
    {
      'id': '#5512',
      'date': 'Oct 15, 2023',
      'amount': '\$32.00',
      'status': 'Delivered',
      'items': ['Salmon Sushi', 'Miso Soup'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final bgColor = isDark ? Color(0xFF101014) : Colors.grey[50];
    final cardColor = isDark ? Color(0xFF1C1C22) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "My Orders",
          style: GoogleFonts.outfit(color: textColor, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(20),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Container(
            margin: EdgeInsets.only(bottom: 20),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.05)),
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(order['id'], style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16, color: textColor)),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: order['status'] == 'Delivered' ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        order['status'],
                        style: TextStyle(
                          color: order['status'] == 'Delivered' ? Colors.green : Colors.red,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Text(order['date'], style: TextStyle(color: Colors.grey, fontSize: 12)),
                Divider(height: 30, color: Colors.white10),
                Text(
                  order['items'].join(', '),
                  style: GoogleFonts.outfit(color: isDark ? Colors.grey[400] : Colors.grey[700], fontSize: 13),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(order['amount'], style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.orange)),
                    ElevatedButton(
                      onPressed: () {
                        // Reorder logic: add items to cart
                        final cart = Provider.of<CartProvider>(context, listen: false);
                        for (var itemName in order['items']) {
                          try {
                            final food = foodMenu.firstWhere((f) => f.name == itemName);
                            cart.addItem(food);
                          } catch (e) {
                            // If item not found in current menu, skip
                          }
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Items added to cart!")),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: EdgeInsets.symmetric(horizontal: 20),
                      ),
                      child: Text("Reorder", style: TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
