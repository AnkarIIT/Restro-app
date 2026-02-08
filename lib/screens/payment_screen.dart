import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:lottie/lottie.dart';
import '../providers/cart.dart';
import '../providers/theme_provider.dart';
import 'order_tracking_screen.dart';

class PaymentScreen extends StatefulWidget {
  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> with TickerProviderStateMixin {
  String _selectedMethod = '';
  late AnimationController _staggerController;
  final List<Widget> _staggeredItems = [];

  @override
  void initState() {
    super.initState();
    _staggerController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1000),
    );
    _staggerController.forward();
  }

  @override
  void dispose() {
    _staggerController.dispose();
    super.dispose();
  }

  void _processPayment() {
    Provider.of<CartProvider>(context, listen: false).clearCart();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.network(
              'https://cdn.prod.website-files.com/5d829bf092d4644f5c42e0ea/5dc23d94dccaf663424b4b1f_success.json',
              width: 150,
              height: 150,
              repeat: false,
            ),
            SizedBox(height: 20),
            Text(
              "Order Confirmed!",
              style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              _selectedMethod == 'Pay on delivery' 
                ? "Please keep cash ready for the rider."
                : "Your payment was successful.",
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(color: Colors.grey),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => OrderTrackingScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: Text("Track Order", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final bgColor = isDark ? Color(0xFF101014) : Colors.white;
    final cardColor = isDark ? Color(0xFF1C1C22) : Colors.grey[50];
    final textColor = isDark ? Colors.white : Colors.black;
    final sectionTitleColor = isDark ? Colors.grey[500] : Colors.grey[600];

    _staggeredItems.clear();
    
    _addItem(_buildSectionHeader("RECOMMENDED", sectionTitleColor));
    _addItem(_buildPaymentCard(cardColor!, [
      _buildPaymentMethodItem("Samsung Pay UPI", "S", Colors.blue),
      _buildDivider(),
      _buildPaymentMethodItem("PhonePe UPI", "Pe", Colors.purple),
      _buildDivider(),
      _buildPaymentMethodItem("Amazon Pay UPI", "pay", Colors.orange),
    ]));

    _addItem(_buildSectionHeader("CARDS", sectionTitleColor));
    _addItem(_buildPaymentCard(cardColor, [
      _buildPaymentMethodItem("Add credit or debit cards", "💳", Colors.grey, showPlus: true),
      _buildDivider(),
      _buildPaymentMethodItem("Add Pluxee", "PX", Colors.blue, showPlus: true),
    ]));

    _addItem(_buildSectionHeader("PAY BY ANY UPI APP", sectionTitleColor));
    _addItem(_buildPaymentCard(cardColor, [
      _buildPaymentMethodItem("POP UPI", "POP", Colors.red),
      _buildDivider(),
      _buildPaymentMethodItem("Add new UPI ID", "UPI", Colors.grey, showPlus: true),
    ]));

    _addItem(_buildSectionHeader("WALLETS", sectionTitleColor));
    _addItem(_buildPaymentCard(cardColor, [
      _buildPaymentMethodItem("Amazon Pay Balance", "pay", Colors.orange, showPlus: true),
      _buildDivider(),
      _buildPaymentMethodItem("Mobikwik", "MK", Colors.blue, showPlus: true),
      _buildDivider(),
      _buildPaymentMethodItem(
        "Zomato Money", 
        Icons.account_balance_wallet, 
        Colors.grey, 
        isUnavailable: true,
        subtitle: "Limited access - Setup required",
      ),
    ]));

    _addItem(_buildSectionHeader("PAY LATER", sectionTitleColor));
    _addItem(_buildPaymentCard(cardColor, [
      _buildPaymentMethodItem("Amazon Pay Later", "pay", Colors.orange, showPlus: true),
      _buildDivider(),
      _buildPaymentMethodItem("LazyPay", "LP", Colors.red, showPlus: true),
    ]));

    _addItem(_buildSectionHeader("NETBANKING", sectionTitleColor));
    _addItem(_buildPaymentCard(cardColor, [
      _buildPaymentMethodItem("Netbanking", "🏦", Colors.grey, showPlus: true),
    ]));

    _addItem(_buildSectionHeader("PAY ON DELIVERY", sectionTitleColor));
    _addItem(_buildPaymentCard(cardColor, [
      _buildPaymentMethodItem(
        "Pay on delivery", 
        "💵", 
        Colors.green, 
        subtitle: "UPI/Cash", 
        onTap: () {
          setState(() => _selectedMethod = 'Pay on delivery');
          _processPayment();
        },
      ),
    ]));

    _addItem(SizedBox(height: 100));

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: false,
        leadingWidth: 40,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Bill total: ₹${(cart.totalAmount * 80).toInt()}",
          style: GoogleFonts.outfit(color: textColor, fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: List.generate(_staggeredItems.length, (index) {
            return _buildStaggeredItem(index, _staggeredItems[index]);
          }),
        ),
      ),
      bottomNavigationBar: Container(
        height: 60,
        color: bgColor,
        padding: EdgeInsets.only(bottom: 20),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.security, size: 14, color: Colors.grey),
              SizedBox(width: 8),
              Text(
                "100% SAFE & SECURE PAYMENTS",
                style: GoogleFonts.outfit(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addItem(Widget item) {
    _staggeredItems.add(item);
  }

  Widget _buildStaggeredItem(int index, Widget child) {
    final staggerAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _staggerController,
        curve: Interval(
          (index / _staggeredItems.length).clamp(0.0, 1.0),
          ((index + 1) / _staggeredItems.length).clamp(0.0, 1.0),
          curve: Curves.easeOut,
        ),
      ),
    );

    return AnimatedBuilder(
      animation: staggerAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: staggerAnimation.value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - staggerAnimation.value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }

  Widget _buildSectionHeader(String title, Color? color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 25, bottom: 12, left: 4),
      child: Text(
        title,
        style: GoogleFonts.outfit(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: color,
          letterSpacing: 1.0,
        ),
      ),
    );
  }

  Widget _buildPaymentCard(Color bgColor, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05), width: 0.5),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildPaymentMethodItem(
    String name, 
    dynamic iconAsset, // Can be IconData or String logo
    Color iconColor, {
      String? subtitle, 
      bool showPlus = false,
      bool isUnavailable = false,
      VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isUnavailable ? null : (onTap ?? () {
          setState(() => _selectedMethod = name);
          _processPayment();
        }),
        borderRadius: BorderRadius.circular(16),
        child: Opacity(
          opacity: isUnavailable ? 0.3 : 1.0,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.grey[300]!, width: 0.5),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 2, offset: Offset(0, 1))
                    ]
                  ),
                  child: Center(
                    child: iconAsset is IconData 
                      ? Icon(iconAsset, color: iconColor, size: 20)
                      : (iconAsset is String && iconAsset.startsWith('http')
                          ? Image.network(iconAsset, width: 24, height: 24)
                          : Text(
                              iconAsset.toString(),
                              style: GoogleFonts.outfit(
                                color: iconColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            )),
                  ),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      ),
                      if (subtitle != null) ...[
                        SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: TextStyle(color: Colors.grey, fontSize: 11),
                        ),
                      ]
                    ],
                  ),
                ),
                if (isUnavailable) Icon(Icons.lock_outline, color: Colors.grey.withOpacity(0.4), size: 14),
                if (!showPlus && !isUnavailable) Icon(Icons.chevron_right, color: Colors.grey.withOpacity(0.4), size: 18),
                if (showPlus) Icon(Icons.add, color: Colors.red[400], size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(height: 1, indent: 70, color: Colors.white.withOpacity(0.05));
  }
}
