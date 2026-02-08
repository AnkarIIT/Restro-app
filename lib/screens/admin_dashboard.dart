import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class AdminDashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final bgColor = isDark ? Color(0xFF101014) : Colors.grey[50];
    final cardColor = isDark ? Color(0xFF1C1C22) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;
    final subTextColor = isDark ? Colors.grey[400] : Colors.grey[600];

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
          "Admin Dashboard",
          style: GoogleFonts.outfit(color: textColor, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, color: textColor),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          // Stats Row
          Row(
            children: [
              _buildStatCard("Total Revenue", "\$12,450", Icons.attach_money, Colors.green, cardColor, textColor, subTextColor),
              SizedBox(width: 15),
              _buildStatCard("Total Orders", "1,245", Icons.shopping_bag, Colors.blue, cardColor, textColor, subTextColor),
            ],
          ),
          SizedBox(height: 15),
          Row(
            children: [
              _buildStatCard("New Customers", "120", Icons.people, Colors.orange, cardColor, textColor, subTextColor),
              SizedBox(width: 15),
              _buildStatCard("Active Tables", "8/20", Icons.table_restaurant, Colors.purple, cardColor, textColor, subTextColor),
            ],
          ),
          SizedBox(height: 30),
          _buildSectionTitle("Sales Trend", textColor),
          SizedBox(height: 15),
          Container(
            height: 200,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: isDark ? Colors.white10 : Colors.grey[200]!),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildBar(0.4, "Mon", isDark),
                _buildBar(0.6, "Tue", isDark),
                _buildBar(0.8, "Wed", isDark),
                _buildBar(1.0, "Thu", isDark),
                _buildBar(0.7, "Fri", isDark),
                _buildBar(0.9, "Sat", isDark),
                _buildBar(0.5, "Sun", isDark),
              ],
            ),
          ),
          SizedBox(height: 30),
          _buildSectionTitle("Inventory Management", textColor),
          SizedBox(height: 15),
          _buildInventoryItem("Premium Buns", "Low Stock", "45 units", Colors.red, cardColor, textColor),
          _buildInventoryItem("Sushi Salmon", "In Stock", "12 kg", Colors.green, cardColor, textColor),
          _buildInventoryItem("Avocado", "Out of Stock", "0 units", Colors.grey, cardColor, textColor),
          SizedBox(height: 30),
          _buildSectionTitle("Staff & Scheduling", textColor),
          SizedBox(height: 15),
          _buildStaffItem("Rahul Verma", "Head Chef", "On Shift", Colors.green, cardColor, textColor, subTextColor),
          _buildStaffItem("Sneh Kapoor", "Manager", "On Shift", Colors.green, cardColor, textColor, subTextColor),
          _buildStaffItem("Amit Singh", "Delivery", "Away", Colors.orange, cardColor, textColor, subTextColor),
          SizedBox(height: 30),
          _buildSectionTitle("CRM & Customers", textColor),
          SizedBox(height: 15),
          _buildCustomerItem("Ankar Gupta", "Gold Member", "24 Orders", cardColor, textColor),
          _buildCustomerItem("Sarah Smith", "Silver Member", "8 Orders", cardColor, textColor),
          SizedBox(height: 30),
          _buildSectionTitle("Recent Orders", textColor),
          SizedBox(height: 15),
          _buildOrderItem("#5521", "Ankar Gupta", "\$45.00", "Preparing", cardColor, textColor, subTextColor),
          _buildOrderItem("#5520", "John Doe", "\$12.50", "Out for Delivery", cardColor, textColor, subTextColor),
          _buildOrderItem("#5519", "Sarah Smith", "\$32.00", "Completed", cardColor, textColor, subTextColor),
          SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, Color textColor) {
    return Text(
      title,
      style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color, Color cardColor, Color textColor, Color subTextColor) {
    return Expanded(
      child: Container(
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
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: color, size: 24),
            ),
            SizedBox(height: 15),
            Text(value, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: textColor)),
            Text(title, style: GoogleFonts.outfit(color: subTextColor, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _buildBar(double heightFactor, String label, bool isDark) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 24,
          height: 140 * heightFactor,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [Colors.black, isDark ? Colors.white24 : Colors.grey[700]!],
            ),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        SizedBox(height: 10),
        Text(label, style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildInventoryItem(String name, String status, String quantity, Color statusColor, Color cardColor, Color textColor) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: textColor)),
              Text(status, style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.bold)),
            ],
          ),
          Text(quantity, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: textColor)),
        ],
      ),
    );
  }

  Widget _buildStaffItem(String name, String role, String status, Color statusColor, Color cardColor, Color textColor, Color subTextColor) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: textColor)),
              Text(role, style: TextStyle(color: subTextColor, fontSize: 11)),
            ],
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Text(status, style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerItem(String name, String type, String orders, Color cardColor, Color textColor) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.orange.withOpacity(0.1),
            child: Text(name[0], style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: textColor)),
                Text(type, style: TextStyle(color: Colors.orange, fontSize: 11, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Text(orders, style: TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildOrderItem(String id, String customer, String amount, String status, Color cardColor, Color textColor, Color subTextColor) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(id, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: textColor)),
              Text(customer, style: TextStyle(color: subTextColor, fontSize: 11)),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amount, style: GoogleFonts.outfit(color: Colors.orange, fontWeight: FontWeight.bold)),
              Text(status, style: TextStyle(color: Colors.blue, fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}
