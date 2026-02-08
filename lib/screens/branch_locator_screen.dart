import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class BranchLocatorScreen extends StatelessWidget {
  final List<Map<String, String>> branches = [
    {
      'name': 'Foodies Downtown',
      'address': '123 Main St, New York',
      'distance': '1.2 km',
      'status': 'Open'
    },
    {
      'name': 'Foodies Westside',
      'address': '456 West Ave, New York',
      'distance': '3.5 km',
      'status': 'Closing Soon'
    },
    {
      'name': 'Foodies Brooklyn',
      'address': '789 Brooklyn Rd, New York',
      'distance': '5.8 km',
      'status': 'Open'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final bgColor = isDark ? Color(0xFF121212) : Colors.white;
    final cardColor = isDark ? Color(0xFF1E1E1E) : Colors.grey[50];
    final textColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Find a Branch", style: GoogleFonts.outfit(color: textColor, fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          // Interactive Mini-Map Simulation
          Container(
            height: 350,
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: isDark ? Color(0xFF1E1E1E) : Colors.blue[50],
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
                  blurRadius: 15,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Stack(
                children: [
                  InteractiveViewer(
                    boundaryMargin: EdgeInsets.all(100),
                    minScale: 0.5,
                    maxScale: 2.0,
                    child: Stack(
                      children: [
                        Image.network(
                          'https://images.unsplash.com/photo-1526778548025-fa2f459cd5ce?q=80&w=2000&auto=format&fit=crop',
                          width: 1000,
                          height: 1000,
                          fit: BoxFit.cover,
                          opacity: AlwaysStoppedAnimation(isDark ? 0.4 : 0.7),
                        ),
                        // Simulated Markers
                        _buildMapMarker(200, 300, "You", isUser: true),
                        _buildMapMarker(150, 450, "Downtown"),
                        _buildMapMarker(400, 200, "Westside"),
                        _buildMapMarker(600, 500, "Brooklyn"),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 20,
                    right: 20,
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), shape: BoxShape.circle),
                      child: Icon(Icons.my_location, color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Nearby Branches", style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: textColor)),
                Text("View All", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 20),
              itemCount: branches.length,
              itemBuilder: (context, index) {
                final branch = branches[index];
                return Container(
                  margin: EdgeInsets.only(bottom: 15),
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: isDark ? Colors.white10 : Colors.grey[200]!),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isDark ? Color(0xFF2C2C34) : Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.store, color: Colors.orange),
                          ),
                          SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(branch['name']!, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16, color: textColor)),
                                Text(branch['address']!, style: GoogleFonts.outfit(color: Colors.grey, fontSize: 13)),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(branch['distance']!, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: Colors.orange)),
                              Text(branch['status']!, style: TextStyle(color: branch['status'] == 'Open' ? Colors.green : Colors.red, fontSize: 12)),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              icon: Icon(Icons.directions, size: 18),
                              label: Text("Directions"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isDark ? Color(0xFF2C2C34) : Colors.black,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              icon: Icon(Icons.call, size: 18),
                              label: Text("Call"),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.orange,
                                side: BorderSide(color: Colors.orange),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                          ),
                        ],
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
  }

  Widget _buildMapMarker(double x, double y, String label, {bool isUser = false}) {
    return Positioned(
      left: x,
      top: y,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
            ),
            child: Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black)),
          ),
          Icon(Icons.location_on, color: isUser ? Colors.blue : Colors.red, size: 30),
        ],
      ),
    );
  }
}
