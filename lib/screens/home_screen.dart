import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:add_to_cart_animation/add_to_cart_animation.dart';
import 'dart:async';
import '../models/food.dart';
import '../providers/cart.dart';
import '../providers/theme_provider.dart';
import 'cart_screen.dart';
import 'details_screen.dart';
import 'reservation_screen.dart';
import 'profile_screen.dart';
import 'notifications_screen.dart';
import 'branch_locator_screen.dart';
import 'chatbot_screen.dart';
import 'admin_dashboard.dart';
import 'order_history_screen.dart';
import 'wallet_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  GlobalKey<CartIconKey> cartKey = GlobalKey<CartIconKey>();
  late Function(GlobalKey) runAddToCartAnimation;
  final PageController _bannerController = PageController();
  int _currentBanner = 0;
  Timer? _bannerTimer;
  String _selectedFilter = 'All';
  bool _isHindi = false;

  final List<Map<String, String>> banners = [
    {'title': '50% OFF', 'subtitle': 'On your first order!', 'color': '0xFFFFE0B2'},
    {'title': 'Free Delivery', 'subtitle': 'On orders above \$30', 'color': '0xFFE1F5FE'},
    {'title': 'Buy 1 Get 1', 'subtitle': 'On all Pizza items', 'color': '0xFFF1F8E9'},
  ];

  final List<String> categories = [
    'Burgers',
    'Pizza',
    'Salads',
    'Sushi',
    'Desserts',
    'Drinks',
    'Appetizers'
  ];

  final List<String> filters = ['All', 'Vegan', 'Spicy', 'Best Seller', 'Must Try'];

  final Map<String, GlobalKey> foodKeys = {};

  GlobalKey _getFoodKey(String id, String prefix) {
    final String keyId = "$prefix-$id";
    if (!foodKeys.containsKey(keyId)) {
      foodKeys[keyId] = GlobalKey();
    }
    return foodKeys[keyId]!;
  }

  @override
  void initState() {
    super.initState();
    _startBannerTimer();
  }

  void _startBannerTimer() {
    _bannerTimer = Timer.periodic(Duration(seconds: 4), (timer) {
      if (_bannerController.hasClients) {
        setState(() {
          _currentBanner = (_currentBanner + 1) % banners.length;
        });
        _bannerController.animateToPage(
          _currentBanner,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  String _t(String en, String hi) => _isHindi ? hi : en;

  void _showVoiceUI() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Container(
        height: 300,
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            Text("Listening...", style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Say 'Add Sushi to cart' or 'Order Burger'", style: TextStyle(color: Colors.grey)),
            Spacer(),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.orange[50], shape: BoxShape.circle),
              child: Icon(Icons.mic, size: 60, color: Colors.orange),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(10, (index) => Container(
                margin: EdgeInsets.symmetric(horizontal: 2),
                width: 4,
                height: 20 + (index % 3 * 10),
                decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(2)),
              )),
            ),
            Spacer(),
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
    
    return AddToCartAnimation(
      cartKey: cartKey,
      height: 30,
      width: 30,
      opacity: 0.85,
      createAddToCartAnimation: (runAddToCartAnimation) {
        this.runAddToCartAnimation = runAddToCartAnimation;
      },
      child: Scaffold(
        backgroundColor: isDark ? Color(0xFF101014) : Colors.grey[50],
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: Builder(
            builder: (context) => IconButton(
              icon: Icon(Icons.menu, color: isDark ? Colors.white : Colors.black),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          ),
          title: Text(
            "Foodies",
            style: GoogleFonts.outfit(
              color: isDark ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.notifications_outlined, color: isDark ? Colors.white : Colors.black),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationsScreen())),
            ),
            IconButton(
              icon: Icon(Icons.shopping_cart_outlined, color: isDark ? Colors.white : Colors.black),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen()),
              ),
            ),
            SizedBox(width: 15),
          ],
        ),
        drawer: Drawer(
          backgroundColor: isDark ? Color(0xFF1C1C22) : Colors.white,
          child: Column(
            children: [
              UserAccountsDrawerHeader(
                decoration: BoxDecoration(color: isDark ? Colors.black : Colors.orange),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=1000&auto=format&fit=crop'),
                ),
                accountName: Text("Ankar Gupta", style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
                accountEmail: Text("ankar@example.com", style: GoogleFonts.outfit()),
              ),
              ListTile(
                leading: Icon(Icons.home_outlined, color: isDark ? Colors.white : Colors.black),
                title: Text(_t("Home", "होम"), style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black)),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: Icon(Icons.history, color: isDark ? Colors.white : Colors.black),
                title: Text(_t("My Orders", "मेरे ऑर्डर"), style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => OrderHistoryScreen()));
                },
              ),
              ListTile(
                leading: Icon(Icons.account_balance_wallet_outlined, color: isDark ? Colors.white : Colors.black),
                title: Text(_t("My Wallet", "मेरा वॉलेट"), style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => WalletScreen()));
                },
              ),
              ListTile(
                leading: Icon(Icons.calendar_today_outlined, color: isDark ? Colors.white : Colors.black),
                title: Text(_t("Reservations", "आरक्षण"), style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ReservationScreen()));
                },
              ),
              ListTile(
                leading: Icon(Icons.location_on_outlined, color: isDark ? Colors.white : Colors.black),
                title: Text(_t("Branch Locator", "शाखा लोकेटर"), style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => BranchLocatorScreen()));
                },
              ),
              ListTile(
                leading: Icon(Icons.dashboard_outlined, color: isDark ? Colors.white : Colors.black),
                title: Text(_t("Admin Dashboard", "एडमिन डैशबोर्ड"), style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => AdminDashboardScreen()));
                },
              ),
              Divider(color: isDark ? Colors.white10 : Colors.grey[200]),
              SwitchListTile(
                secondary: Icon(Icons.dark_mode_outlined, color: isDark ? Colors.white : Colors.black),
                title: Text(_t("Dark Mode", "डार्क मोड"), style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black)),
                value: themeProvider.isDarkMode,
                onChanged: (val) => themeProvider.toggleTheme(),
              ),
              SwitchListTile(
                secondary: Icon(Icons.language, color: isDark ? Colors.white : Colors.black),
                title: Text("Hindi / हिंदी", style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black)),
                value: _isHindi,
                onChanged: (val) => setState(() => _isHindi = val),
              ),
              ListTile(
                leading: Icon(Icons.settings_outlined, color: isDark ? Colors.white : Colors.black),
                title: Text(_t("Settings", "सेटिंग्स"), style: GoogleFonts.outfit(color: isDark ? Colors.white : Colors.black)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen()));
                },
              ),
            ],
          ),
        ),
        body: ListView(
          padding: EdgeInsets.zero,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10),
                  Text(
                    _t("Delicious Food", "स्वादिष्ट खाना"),
                    style: GoogleFonts.outfit(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  Text(
                    _t("Freshly cooked for you!", "आपके लिए ताज़ा पकाया हुआ!"),
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 25),
                  TextField(
                    style: TextStyle(color: isDark ? Colors.white : Colors.black),
                    decoration: InputDecoration(
                      hintText: _t("Search your favorite food", "अपना पसंदीदा खाना खोजें"),
                      hintStyle: TextStyle(color: isDark ? Colors.grey[500] : Colors.grey[400]),
                      prefixIcon: Icon(Icons.search, color: isDark ? Colors.grey[400] : Colors.grey),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.mic, color: Colors.orange),
                        onPressed: () => _showVoiceUI(),
                      ),
                      filled: true,
                      fillColor: isDark ? Color(0xFF1E1E1E) : Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            // AI Personalized Suggestions Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Icon(Icons.auto_awesome, color: Colors.orange, size: 20),
                  SizedBox(width: 10),
                  Text(
                    _t("AI For You", "आपके लिए AI"),
                    style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            Container(
              height: 120,
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  final food = foodMenu[index + 3]; // Just picking some items
                  return Container(
                    margin: EdgeInsets.only(right: 15),
                    width: 300,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isDark ? Color(0xFF1E1E1E) : Colors.orange[50],
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: isDark ? Colors.white10 : Colors.orange[100]!),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(food.imagePath, width: 80, height: 80, fit: BoxFit.cover),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("AI Suggests:", style: GoogleFonts.outfit(color: Colors.orange[800], fontSize: 10, fontWeight: FontWeight.bold)),
                              Text(food.name, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black), maxLines: 1),
                              Text("You might love this!", style: TextStyle(fontSize: 10, color: Colors.grey)),
                            ],
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios, size: 14, color: Colors.orange),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 25),
            // Trending Near You (Social Feed)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Icon(Icons.trending_up, color: Colors.blue, size: 20),
                  SizedBox(width: 10),
                  Text(
                    _t("Trending Near You", "आपके पास ट्रेंडिंग"),
                    style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            Container(
              height: 180,
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  final users = [
                    {'name': 'Rohan', 'avatar': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?q=80&w=200', 'action': 'just ordered', 'food': 'Margherita Pizza'},
                    {'name': 'Priya', 'avatar': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=200', 'action': 'rated 5★', 'food': 'Salmon Sushi'},
                    {'name': 'Amit', 'avatar': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=200', 'action': 'is craving', 'food': 'Double Burger'},
                    {'name': 'Sanya', 'avatar': 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?q=80&w=200', 'action': 'ordered', 'food': 'Chocolate Lava'},
                  ];
                  final person = users[index];
                  return Container(
                    width: 160,
                    margin: EdgeInsets.only(right: 15),
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: isDark ? Color(0xFF1E1E1E) : Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: isDark ? Colors.white10 : Colors.grey[200]!),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(radius: 12, backgroundImage: NetworkImage(person['avatar']!)),
                            SizedBox(width: 8),
                            Expanded(child: Text(person['name']!, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: isDark ? Colors.white : Colors.black), maxLines: 1)),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(person['action']!, style: TextStyle(color: Colors.grey, fontSize: 10)),
                        Text(person['food']!, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14, color: isDark ? Colors.white : Colors.black), maxLines: 2),
                        Spacer(),
                        ElevatedButton(
                          onPressed: () {},
                          child: Text("Try it", style: TextStyle(fontSize: 10)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.withOpacity(0.1),
                            foregroundColor: Colors.blue,
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            minimumSize: Size(double.infinity, 30),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 25),
            // Smart Dietary Filters
            Container(
              height: 45,
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: filters.length,
                itemBuilder: (context, index) {
                  bool isSelected = _selectedFilter == filters[index];
                  return GestureDetector(
                    onTap: () => setState(() => _selectedFilter = filters[index]),
                    child: Container(
                      margin: EdgeInsets.only(right: 10),
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.black : (isDark ? Color(0xFF1E1E1E) : Colors.white),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: isSelected ? Colors.black : (isDark ? Colors.white24 : Colors.grey[200]!)),
                      ),
                      child: Text(
                        filters[index],
                        style: TextStyle(color: isSelected ? Colors.white : (isDark ? Colors.white : Colors.black), fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 25),
            // Discount Banners
            Container(
              height: 160,
              child: PageView.builder(
                controller: _bannerController,
                itemCount: banners.length,
                itemBuilder: (context, index) {
                  final banner = banners[index];
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Color(int.parse(banner['color']!)),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              banner['title']!,
                              style: GoogleFonts.outfit(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.orange[900],
                              ),
                            ),
                            Text(
                              banner['subtitle']!,
                              style: GoogleFonts.outfit(
                                fontSize: 16,
                                color: Colors.grey[800],
                              ),
                            ),
                          ],
                        ),
                        Icon(Icons.fastfood, size: 60, color: Colors.orange[800]!.withOpacity(0.5)),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 25),
            // Recently Ordered Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                _t("Recently Ordered", "हाल के ऑर्डर"),
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 15),
            Container(
              height: 100,
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  final food = foodMenu[index];
                  final widgetKey = _getFoodKey(food.id, "recent");
                  return Container(
                    margin: EdgeInsets.only(right: 15),
                    width: 250,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isDark ? Color(0xFF1E1E1E) : Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: isDark ? Colors.white10 : Colors.grey[200]!),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            food.imagePath, 
                            width: 60, 
                            height: 60, 
                            fit: BoxFit.cover,
                            key: widgetKey,
                          ),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(food.name, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1),
                              Text("\$${food.price}", style: GoogleFonts.outfit(color: Colors.orange, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.refresh, size: 20, color: Colors.grey),
                          onPressed: () {
                            Provider.of<CartProvider>(context, listen: false).addItem(food);
                            runAddToCartAnimation(widgetKey);
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 25),
            // Category Sections
            ...categories.map((category) {
              final items = foodMenu.where((f) {
                bool matchesCategory = f.category == category;
                if (_selectedFilter == 'All') return matchesCategory;
                return matchesCategory && f.tags.contains(_selectedFilter);
              }).toList();
              
              if (items.isEmpty) return SizedBox();
              
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _t(category, category == 'Burgers' ? 'बर्गर' : category), // Partial hi translation for demo
                          style: GoogleFonts.outfit(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: Text(_t("See All", "सभी देखें"), style: TextStyle(color: Colors.orange)),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 260,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final food = items[index];
                          final widgetKey = _getFoodKey(food.id, category);
                          
                          return Container(
                            width: 180,
                            margin: EdgeInsets.only(right: 15, bottom: 10),
                            decoration: BoxDecoration(
                              color: isDark ? Color(0xFF1E1E1E) : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
                                  blurRadius: 10,
                                  offset: Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => DetailsScreen(food: food)),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                      child: Stack(
                                        children: [
                                          Image.network(
                                            food.imagePath,
                                            fit: BoxFit.cover,
                                            width: double.infinity,
                                            key: widgetKey,
                                          ),
                                          if (food.tags.isNotEmpty)
                                            Positioned(
                                              top: 10,
                                              left: 10,
                                              child: Container(
                                                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: Colors.black.withOpacity(0.7),
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                                child: Text(
                                                  food.tags[0],
                                                  style: GoogleFonts.outfit(
                                                    color: Colors.white,
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        food.name,
                                        style: GoogleFonts.outfit(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: 5),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "\$${food.price}",
                                            style: GoogleFonts.outfit(
                                              color: Colors.orange,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              Provider.of<CartProvider>(context, listen: false).addItem(food);
                                              runAddToCartAnimation(widgetKey);
                                            },
                                            child: Container(
                                              padding: EdgeInsets.all(5),
                                              decoration: BoxDecoration(
                                                color: Colors.black,
                                                borderRadius: BorderRadius.circular(8),
                                              ),
                                              child: Icon(Icons.add, color: Colors.white, size: 18),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
            SizedBox(height: 100),
          ],
        ),
        floatingActionButton: Padding(
          padding: EdgeInsets.only(bottom: cart.items.isNotEmpty ? 80 : 0),
          child: FloatingActionButton(
            backgroundColor: Colors.orange,
            child: Icon(Icons.smart_toy, color: Colors.white),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ChatbotScreen())),
          ),
        ),
        bottomSheet: cart.items.isNotEmpty 
          ? Container(
              margin: EdgeInsets.all(20),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              decoration: BoxDecoration(
                color: Colors.green[600],
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5)),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      AddToCartIcon(
                        key: cartKey,
                        icon: Icon(Icons.shopping_bag_outlined, color: Colors.white),
                        badgeOptions: BadgeOptions(active: false),
                      ),
                      SizedBox(width: 15),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${cart.itemCount} items added",
                            style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "Extra charges may apply",
                            style: GoogleFonts.outfit(color: Colors.white70, fontSize: 10),
                          ),
                        ],
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CartScreen()),
                    ),
                    child: Row(
                      children: [
                        Text(
                          "View Cart",
                          style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Icon(Icons.arrow_right, color: Colors.white),
                      ],
                    ),
                  ),
                ],
              ),
            )
          : null,
      ),
    );
  }
}
