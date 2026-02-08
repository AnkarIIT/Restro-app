import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import 'order_history_screen.dart';
import 'wallet_screen.dart';

class ProfileScreen extends StatelessWidget {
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
          "My Profile",
          style: GoogleFonts.outfit(color: textColor, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          // Profile Header
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=1000&auto=format&fit=crop'),
                ),
                SizedBox(height: 15),
                Text("Ankar Gupta", style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: textColor)),
                Text("Gold Member", style: GoogleFonts.outfit(color: Colors.orange[800], fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          SizedBox(height: 30),
          // Loyalty Section
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: isDark ? [Color(0xFF2C2C2E), Colors.black] : [Colors.black87, Colors.black]),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Loyalty Points", style: GoogleFonts.outfit(color: Colors.white, fontSize: 18)),
                    Icon(Icons.stars, color: Colors.orange, size: 30),
                  ],
                ),
                SizedBox(height: 10),
                Text("2,450", style: GoogleFonts.outfit(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                SizedBox(height: 15),
                LinearProgressIndicator(
                  value: 0.7,
                  backgroundColor: Colors.white24,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
                  borderRadius: BorderRadius.circular(10),
                ),
                SizedBox(height: 10),
                Text("550 points more for Platinum status", style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          SizedBox(height: 30),
          _buildSectionTitle("My Badges", textColor),
          SizedBox(height: 15),
          Container(
            height: 80,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildBadge("Foodie", Icons.restaurant, Colors.orange),
                _buildBadge("Regular", Icons.timer, Colors.blue),
                _buildBadge("Critic", Icons.rate_review, Colors.purple),
                _buildBadge("Eco-Friendly", Icons.eco, Colors.green),
              ],
            ),
          ),
          SizedBox(height: 30),
          _buildSectionTitle("Wallet & Balance", textColor),
          SizedBox(height: 15),
          Container(
            padding: EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.05)),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.orange.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                  child: Icon(Icons.account_balance_wallet, color: Colors.orange),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Available Balance", style: TextStyle(color: subTextColor, fontSize: 12)),
                      Text("\$125.50", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18, color: textColor)),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => WalletScreen())),
                  child: Text("MANAGE", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          SizedBox(height: 30),
          _buildSectionTitle("Rewards", textColor),
          SizedBox(height: 15),
          _buildRewardItem("Free Burger", "Valid on orders above \$20", Icons.fastfood, cardColor, textColor, subTextColor),
          _buildRewardItem("20% Discount", "Exclusive for Gold members", Icons.discount, cardColor, textColor, subTextColor),
          SizedBox(height: 30),
          _buildSectionTitle("Settings & History", textColor),
          SizedBox(height: 15),
          _buildSettingItem("Order History", Icons.history, cardColor, textColor, () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => OrderHistoryScreen()));
          }),
          _buildSettingItem("Delivery Addresses", Icons.location_on_outlined, cardColor, textColor, () {}),
          _buildSettingItem("Payment Methods", Icons.payment, cardColor, textColor, () {}),
          _buildSettingItem("App Language", Icons.language, cardColor, textColor, () {}),
          SizedBox(height: 20),
          TextButton(
            onPressed: () {},
            child: Text("Logout", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, Color textColor) {
    return Text(
      title,
      style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: textColor),
    );
  }

  Widget _buildRewardItem(String title, String subtitle, IconData icon, Color cardColor, Color textColor, Color subTextColor) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.orange.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: Colors.orange),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: textColor)),
                Text(subtitle, style: GoogleFonts.outfit(color: subTextColor, fontSize: 11)),
              ],
            ),
          ),
          Text("REDEEM", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildBadge(String label, IconData icon, Color color) {
    return Container(
      width: 80,
      margin: EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 30),
          SizedBox(height: 5),
          Text(label, style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  Widget _buildSettingItem(String title, IconData icon, Color cardColor, Color textColor, VoidCallback onTap) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.grey[500]),
        title: Text(title, style: GoogleFonts.outfit(color: textColor)),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}
