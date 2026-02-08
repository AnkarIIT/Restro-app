import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import 'dart:async';

class OrderTrackingScreen extends StatefulWidget {
  @override
  _OrderTrackingScreenState createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  int _currentStep = 0;
  final List<Map<String, String>> _steps = [
    {'title': 'Order Placed', 'subtitle': 'Your order has been received'},
    {'title': 'Preparing', 'subtitle': 'The chef is cooking your meal'},
    {'title': 'On the Way', 'subtitle': 'Our rider is heading your way'},
    {'title': 'Delivered', 'subtitle': 'Enjoy your delicious meal!'},
  ];

  @override
  void initState() {
    super.initState();
    _simulateProgress();
  }

  void _simulateProgress() {
    Timer.periodic(Duration(seconds: 5), (timer) {
      if (_currentStep < _steps.length - 1) {
        setState(() {
          _currentStep++;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final bgColor = isDark ? Color(0xFF121212) : Colors.white;
    final cardColor = isDark ? Color(0xFF1E1E1E) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: bgColor,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
          child: IconButton(
            icon: Icon(Icons.close, color: textColor, size: 20),
            onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
          ),
        ),
      ),
      body: Stack(
        children: [
          // Full-screen Map Simulation
          Positioned.fill(
            child: InteractiveViewer(
              boundaryMargin: EdgeInsets.all(500),
              minScale: 0.1,
              maxScale: 2.0,
              initialScale: 1.0,
              child: Stack(
                children: [
                  Image.network(
                    'https://images.unsplash.com/photo-1526778548025-fa2f459cd5ce?q=80&w=2000&auto=format&fit=crop',
                    width: 2000,
                    height: 2000,
                    fit: BoxFit.cover,
                    opacity: AlwaysStoppedAnimation(isDark ? 0.4 : 0.8),
                  ),
                  // Animated Rider Marker
                  _buildAnimatedRiderMarker(),
                  // User Location Marker
                  _buildMapMarker(1000, 1000, "You", isUser: true),
                ],
              ),
            ),
          ),
          
          // Bottom Info Panel
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Rider Info
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundImage: NetworkImage('https://images.unsplash.com/photo-1500648767791-00dcc994a43e?q=80&w=200&auto=format&fit=crop'),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Rahul Kumar", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18, color: textColor)),
                            Text("Your rider is on the way", style: TextStyle(color: Colors.grey, fontSize: 13)),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(color: Colors.green[50], shape: BoxShape.circle),
                        child: Icon(Icons.call, color: Colors.green),
                      ),
                    ],
                  ),
                  SizedBox(height: 25),
                  
                  // Progress Steps (Horizontal or Vertical - using Vertical for clarity)
                  Container(
                    height: 120,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _steps.length,
                      itemBuilder: (context, index) {
                        bool isActive = index <= _currentStep;
                        bool isCurrent = index == _currentStep;
                        return Container(
                          width: 100,
                          margin: EdgeInsets.only(right: 15),
                          child: Column(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: isActive ? Colors.orange : (isDark ? Colors.white10 : Colors.grey[100]),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  index == 0 ? Icons.receipt_long :
                                  index == 1 ? Icons.outdoor_grill :
                                  index == 2 ? Icons.delivery_dining : Icons.check_circle,
                                  color: isActive ? Colors.white : Colors.grey,
                                  size: 20,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                _steps[index]['title']!,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.outfit(
                                  fontSize: 11,
                                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                                  color: isActive ? Colors.orange : Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  
                  SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark ? Colors.white : Colors.black,
                      foregroundColor: isDark ? Colors.black : Colors.white,
                      minimumSize: Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    child: Text("Back to Home", style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapMarker(double x, double y, String label, {bool isUser = false}) {
    return Positioned(
      left: x,
      top: y,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)]),
            child: Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black)),
          ),
          Icon(Icons.location_on, color: isUser ? Colors.blue : Colors.red, size: 40),
        ],
      ),
    );
  }

  Widget _buildAnimatedRiderMarker() {
    // Basic simulation: rider moves towards (1000, 1000) based on _currentStep
    double progress = _currentStep / (_steps.length - 1);
    double startX = 1500;
    double startY = 500;
    double endX = 1000;
    double endY = 1000;
    
    double currentX = startX + (endX - startX) * progress;
    double currentY = startY + (endY - startY) * progress;

    return Positioned(
      left: currentX,
      top: currentY,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(8)),
            child: Text("Rider", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
          ),
          Icon(Icons.delivery_dining, color: Colors.orange, size: 40),
        ],
      ),
    );
  }
}
