class Food {
  final String id;
  final String name;
  final String description;
  final String imagePath;
  final double price;
  final double rating;
  final String category;
  bool isFavorite;
  final List<String> tags;
  final int reviewsCount;

  Food({
    required this.id,
    required this.name,
    required this.description,
    required this.imagePath,
    required this.price,
    required this.rating,
    required this.category,
    this.isFavorite = false,
    this.tags = const [],
    this.reviewsCount = 100,
  });
}

final List<Food> foodMenu = [
  Food(
    id: '1',
    name: 'Classic Burger',
    description: 'A juicy beef patty with fresh lettuce, tomato, and our secret sauce.',
    imagePath: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?q=80&w=1000&auto=format&fit=crop',
    price: 12.99,
    rating: 4.5,
    category: 'Burgers',
    tags: ['Best Seller', 'Popular'],
    reviewsCount: 128,
  ),
  Food(
    id: '2',
    name: 'Margherita Pizza',
    description: 'Fresh mozzarella, basil, and tomato sauce on a thin crust.',
    imagePath: 'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?q=80&w=1000&auto=format&fit=crop',
    price: 14.99,
    rating: 4.8,
    category: 'Pizza',
    tags: ['Must Try', 'Veg'],
    reviewsCount: 256,
  ),
  Food(
    id: '3',
    name: 'Caesar Salad',
    description: 'Crisp romaine lettuce, croutons, and parmesan cheese with Caesar dressing.',
    imagePath: 'https://images.unsplash.com/photo-1550304943-4f24f54ddde9?q=80&w=1000&auto=format&fit=crop',
    price: 10.99,
    rating: 4.3,
    category: 'Salads',
    tags: ['Healthy'],
    reviewsCount: 89,
  ),
  Food(
    id: '4',
    name: 'Sushi Platter',
    description: 'A variety of fresh tuna, salmon, and avocado rolls.',
    imagePath: 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?q=80&w=1000&auto=format&fit=crop',
    price: 24.99,
    rating: 4.9,
    category: 'Sushi',
    tags: ['Premium', 'Fresh'],
    reviewsCount: 320,
  ),
  Food(
    id: '5',
    name: 'Pepperoni Pizza',
    description: 'Loaded with spicy pepperoni and gooey cheese.',
    imagePath: 'https://images.unsplash.com/photo-1628840042765-356cda07504e?q=80&w=1000&auto=format&fit=crop',
    price: 16.99,
    rating: 4.7,
    category: 'Pizza',
    tags: ['Spicy', 'Popular'],
    reviewsCount: 175,
  ),
  Food(
    id: '6',
    name: 'Chocolate Lava Cake',
    description: 'Warm, gooey chocolate center served with vanilla ice cream.',
    imagePath: 'https://images.unsplash.com/photo-1624353334580-c045330e7041?q=80&w=1000&auto=format&fit=crop',
    price: 8.99,
    rating: 4.9,
    category: 'Desserts',
    tags: ['Sweet', 'Best Seller'],
    reviewsCount: 210,
  ),
  Food(
    id: '7',
    name: 'Fresh Mango Smoothie',
    description: 'Cool and refreshing mango blend.',
    imagePath: 'https://images.unsplash.com/photo-1623065422902-30a2d299bbe4?q=80&w=1000&auto=format&fit=crop',
    price: 5.99,
    rating: 4.6,
    category: 'Drinks',
    tags: ['Cold', 'Fresh'],
    reviewsCount: 64,
  ),
  Food(
    id: '8',
    name: 'BBQ Wings',
    description: 'Crispy chicken wings tossed in smoked BBQ sauce.',
    imagePath: 'https://images.unsplash.com/photo-1527477396000-e27163b481c2?q=80&w=1000&auto=format&fit=crop',
    price: 13.99,
    rating: 4.4,
    category: 'Appetizers',
    tags: ['Spicy', 'Crispy'],
    reviewsCount: 142,
  ),
];
