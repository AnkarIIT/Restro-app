import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/food.dart';
import '../providers/cart.dart';
import '../providers/theme_provider.dart';

class DetailsScreen extends StatefulWidget {
  final Food food;

  DetailsScreen({required this.food});

  @override
  _DetailsScreenState createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final bgColor = isDark ? Color(0xFF121212) : Colors.white;
    final cardColor = isDark ? Color(0xFF1E1E1E) : Colors.grey[50];

    return Scaffold(
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              children: [
                Hero(
                  tag: widget.food.id,
                  child: Stack(
                    children: [
                      Container(
                        height: MediaQuery.of(context).size.height * 0.45,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(widget.food.imagePath),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        right: 20,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Launching AR View for ${widget.food.name}... (Simulation)")),
                            );
                          },
                          icon: Icon(Icons.view_in_ar, size: 18),
                          label: Text("View in 3D", style: TextStyle(fontSize: 12)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white.withOpacity(0.9),
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container( // Removed Expanded as it's inside SingleChildScrollView now
                  padding: EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.food.name,
                                style: GoogleFonts.outfit(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : Colors.black,
                                ),
                              ),
                              if (widget.food.tags.isNotEmpty)
                                Row(
                                  children: widget.food.tags
                                      .map((tag) => Container(
                                            margin: EdgeInsets.only(right: 8, top: 4),
                                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: Colors.orange.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                            child: Text(
                                              tag,
                                              style: GoogleFonts.outfit(
                                                color: Colors.orange[900],
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ))
                                      .toList(),
                                ),
                            ],
                          ),
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  widget.food.isFavorite ? Icons.favorite : Icons.favorite_border,
                                  color: Colors.red,
                                  size: 30,
                                ),
                                onPressed: () => setState(() => widget.food.isFavorite = !widget.food.isFavorite),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.orange.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.star, color: Colors.orange, size: 20),
                                    SizedBox(width: 5),
                                    Text(
                                      "${widget.food.rating}",
                                      style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Text("Description", style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
                      SizedBox(height: 10),
                      Text(
                        widget.food.description,
                        style: GoogleFonts.outfit(fontSize: 16, color: isDark ? Colors.grey[400] : Colors.grey[600], height: 1.5),
                      ),
                      SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Customer Reviews (${widget.food.reviewsCount})", style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
                          TextButton(onPressed: () {}, child: Text("Write a review", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold))),
                        ],
                      ),
                      SizedBox(height: 10),
                      _buildReview("Ananya Sharma", 5, "Perfectly balanced flavors. Delivery was super fast!", "2 days ago", 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=200', isDark),
                      _buildReview("Vikram Singh", 4, "Generous portion size and really fresh ingredients.", "4 days ago", 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?q=80&w=200', isDark),
                      SizedBox(height: 100), // Space for bottom bar
                    ],
                  ),
                ),
              ],
            ),
            // Back Button
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: CircleAvatar(
                  backgroundColor: isDark ? Colors.black54 : Colors.white,
                  child: IconButton(
                    icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        decoration: BoxDecoration(
          color: isDark ? Color(0xFF1C1C22) : Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0, -5))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Price", style: GoogleFonts.outfit(color: Colors.grey[500], fontSize: 14)),
                Text("\$${widget.food.price}", style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.orange)),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                Provider.of<CartProvider>(context, listen: false).addItem(widget.food);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Added to cart!"), behavior: SnackBarBehavior.floating));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? Colors.white : Colors.black,
                foregroundColor: isDark ? Colors.black : Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: Text("Add to Cart", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReview(String name, int rating, String comment, String date, String avatarUrl, bool isDark) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? Color(0xFF25252D) : Colors.grey[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(radius: 15, backgroundImage: NetworkImage(avatarUrl)),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14, color: isDark ? Colors.white : Colors.black)),
                    Text(date, style: TextStyle(color: Colors.grey, fontSize: 10)),
                  ],
                ),
              ),
              Row(
                children: List.generate(5, (index) => Icon(Icons.star, size: 12, color: index < rating ? Colors.amber : Colors.grey[300])),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(comment, style: GoogleFonts.outfit(color: isDark ? Colors.grey[400] : Colors.grey[600], fontSize: 13)),
        ],
      ),
    );
  }
}
