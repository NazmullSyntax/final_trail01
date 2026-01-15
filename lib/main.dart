import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ==================== MODELS ====================
class Product {
  final String id;
  final String name;
  final String description;
  final String category;
  final String imageUrl;
  final List<Shop> shops;
  bool isFavorite;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.imageUrl,
    required this.shops,
    this.isFavorite = false,
  });
}

class Shop {
  final String id;
  final String name;
  final double price;
  final double rating;
  final int deliveryDays;
  final bool freeShipping;
  final int stock;
  final String imageUrl;
  final String returnPolicy;
  final double discount;

  Shop({
    required this.id,
    required this.name,
    required this.price,
    required this.rating,
    required this.deliveryDays,
    this.freeShipping = false,
    required this.stock,
    required this.imageUrl,
    this.returnPolicy = '30 Days',
    this.discount = 0.0,
  });

  double get discountedPrice => price - (price * discount / 100);
  bool get hasDiscount => discount > 0;
}

class CartItem {
  final Product product;
  final Shop shop;
  int quantity;

  CartItem({
    required this.product,
    required this.shop,
    this.quantity = 1,
  });

  double get totalPrice => shop.discountedPrice * quantity;
}

// ==================== DUMMY DATA ====================
class DummyData {
  static List<Shop> shops = [
    Shop(
      id: 's1',
      name: 'TechWorld',
      price: 299.99,
      rating: 4.5,
      deliveryDays: 2,
      freeShipping: true,
      stock: 15,
      imageUrl: 'https://picsum.photos/100?random=shop1',
      returnPolicy: '30 Days',
      discount: 10,
    ),
    Shop(
      id: 's2',
      name: 'GadgetHub',
      price: 285.50,
      rating: 4.2,
      deliveryDays: 3,
      freeShipping: false,
      stock: 8,
      imageUrl: 'https://picsum.photos/100?random=shop2',
      returnPolicy: '15 Days',
      discount: 5,
    ),
    Shop(
      id: 's3',
      name: 'ElectroMart',
      price: 315.00,
      rating: 4.7,
      deliveryDays: 1,
      freeShipping: true,
      stock: 20,
      imageUrl: 'https://picsum.photos/100?random=shop3',
      returnPolicy: '45 Days',
      discount: 15,
    ),
    Shop(
      id: 's4',
      name: 'AudioPro',
      price: 275.00,
      rating: 4.0,
      deliveryDays: 4,
      freeShipping: true,
      stock: 12,
      imageUrl: 'https://picsum.photos/100?random=shop4',
      returnPolicy: '30 Days',
    ),
    Shop(
      id: 's5',
      name: 'SmartDeals',
      price: 265.99,
      rating: 3.8,
      deliveryDays: 5,
      freeShipping: false,
      stock: 5,
      imageUrl: 'https://picsum.photos/100?random=shop5',
      returnPolicy: '7 Days',
      discount: 20,
    ),
  ];

  static List<Product> products = [
    Product(
      id: 'p1',
      name: 'Wireless Headphones',
      description: 'Premium noise cancelling headphones with 40hr battery',
      category: 'Electronics',
      imageUrl: 'https://picsum.photos/200?random=headphone',
      shops: [shops[0], shops[1], shops[2], shops[3]],
    ),
    Product(
      id: 'p2',
      name: 'Smart Watch Series 5',
      description: 'Fitness tracker with GPS and heart rate monitor',
      category: 'Electronics',
      imageUrl: 'https://picsum.photos/200?random=watch',
      shops: [shops[0], shops[2], shops[4]],
    ),
    Product(
      id: 'p3',
      name: 'Running Shoes Pro',
      description: 'Lightweight running shoes with air cushion technology',
      category: 'Fashion',
      imageUrl: 'https://picsum.photos/200?random=shoes',
      shops: [shops[1], shops[3], shops[4]],
    ),
    Product(
      id: 'p4',
      name: 'Gaming Laptop',
      description: 'RTX 4070, 16GB RAM, 1TB SSD, 240Hz display',
      category: 'Electronics',
      imageUrl: 'https://picsum.photos/200?random=laptop',
      shops: [shops[0], shops[2]],
    ),
    Product(
      id: 'p5',
      name: 'Coffee Machine',
      description: 'Automatic espresso machine with milk frother',
      category: 'Home',
      imageUrl: 'https://picsum.photos/200?random=coffee',
      shops: [shops[1], shops[3], shops[4]],
    ),
    Product(
      id: 'p6',
      name: 'Yoga Mat Premium',
      description: 'Eco-friendly, non-slip yoga mat with carrying strap',
      category: 'Sports',
      imageUrl: 'https://picsum.photos/200?random=yoga',
      shops: [shops[0], shops[1], shops[2], shops[3], shops[4]],
    ),
    Product(
      id: 'p7',
      name: 'Smartphone X12',
      description: '6.7" AMOLED, 256GB, 5G, 200MP camera',
      category: 'Electronics',
      imageUrl: 'https://picsum.photos/200?random=phone',
      shops: [shops[0], shops[2], shops[4]],
    ),
    Product(
      id: 'p8',
      name: 'Winter Jacket',
      description: 'Waterproof winter jacket with thermal insulation',
      category: 'Fashion',
      imageUrl: 'https://picsum.photos/200?random=jacket',
      shops: [shops[1], shops[3]],
    ),
  ];

  static List<String> categories = [
    'All',
    'Electronics',
    'Fashion',
    'Home',
    'Sports',
  ];
}

// ==================== MAIN APP ====================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShopCompare - Multi Store E-Commerce',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey.shade50,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 2,
          centerTitle: true,
        ),
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ==================== HOME SCREEN ====================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Product> _favorites = [];
  final List<CartItem> _cartItems = [];
  String _selectedCategory = 'All';
  String _searchQuery = '';
  int _currentIndex = 0;

  final List<Widget> _screens = [];

  @override
  void initState() {
    super.initState();
    _screens.addAll([
      _buildHomeContent(),
      _buildCategoriesScreen(),
      const CartScreen(cartItems: []),
      const FavoritesScreen(favorites: []),
      _buildProfileScreen(),
    ]);
  }

  void _addToCart(Product product, Shop shop) {
    setState(() {
      final existingIndex = _cartItems.indexWhere(
        (item) => item.product.id == product.id && item.shop.id == shop.id,
      );
      
      if (existingIndex >= 0) {
        _cartItems[existingIndex].quantity++;
      } else {
        _cartItems.add(CartItem(product: product, shop: shop));
      }
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${product.name} added to cart from ${shop.name}'),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    });
  }

  void _toggleFavorite(Product product) {
    setState(() {
      product.isFavorite = !product.isFavorite;
      if (product.isFavorite) {
        _favorites.add(product);
      } else {
        _favorites.removeWhere((p) => p.id == product.id);
      }
    });
  }

  List<Product> get _filteredProducts {
    List<Product> filtered = DummyData.products;
    
    if (_selectedCategory != 'All') {
      filtered = filtered.where((p) => p.category == _selectedCategory).toList();
    }
    
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((p) => 
        p.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        p.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        p.category.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }
    
    return filtered;
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          
          // Categories Horizontal List
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: DummyData.categories.length,
              itemBuilder: (context, index) {
                final category = DummyData.categories[index];
                final isSelected = _selectedCategory == category;
                
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                    backgroundColor: Colors.white,
                    selectedColor: Colors.blueAccent,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  ),
                );
              },
            ),
          ),
          
          // Products Grid
          GridView.builder(
            padding: const EdgeInsets.all(16),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.75,
            ),
            itemCount: _filteredProducts.length,
            itemBuilder: (context, index) {
              final product = _filteredProducts[index];
              final cheapestShop = product.shops.reduce(
                (a, b) => a.discountedPrice < b.discountedPrice ? a : b
              );
              
              return ProductCard(
                product: product,
                cheapestShop: cheapestShop,
                onAddToCart: () => _addToCart(product, cheapestShop),
                onToggleFavorite: () => _toggleFavorite(product),
                onViewShops: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ShopComparisonScreen(product: product),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesScreen() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.2,
      ),
      itemCount: DummyData.categories.length - 1,
      itemBuilder: (context, index) {
        final category = DummyData.categories[index + 1];
        final categoryProducts = DummyData.products
            .where((p) => p.category == category)
            .toList();
        
        return Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: InkWell(
            onTap: () {
              setState(() {
                _selectedCategory = category;
                _currentIndex = 0;
              });
            },
            borderRadius: BorderRadius.circular(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _getCategoryIcon(category),
                  size: 48,
                  color: Colors.blue,
                ),
                const SizedBox(height: 8),
                Text(
                  category,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${categoryProducts.length} items',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Electronics':
        return Icons.electrical_services;
      case 'Fashion':
        return Icons.shopping_bag;
      case 'Home':
        return Icons.home;
      case 'Sports':
        return Icons.sports_basketball;
      default:
        return Icons.category;
    }
  }

  Widget _buildProfileScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 60,
            backgroundColor: Colors.blue,
            child: Icon(
              Icons.person,
              size: 60,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Welcome to ShopCompare',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Compare prices across multiple stores',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 30),
          Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                _buildProfileStat('Total Products', DummyData.products.length.toString()),
                _buildProfileStat('Total Stores', DummyData.shops.length.toString()),
                _buildProfileStat('Cart Items', _cartItems.length.toString()),
                _buildProfileStat('Favorites', _favorites.length.toString()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileStat(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 16),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ShopCompare'),
        actions: [
          if (_currentIndex == 0)
            Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: () {
                    setState(() {
                      _currentIndex = 2;
                    });
                  },
                ),
                if (_cartItems.isNotEmpty)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.red,
                      child: Text(
                        _cartItems.length.toString(),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          _buildHomeContent(),
          _buildCategoriesScreen(),
          CartScreen(cartItems: _cartItems),
          FavoritesScreen(favorites: _favorites),
          _buildProfileScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ==================== PRODUCT CARD ====================
class ProductCard extends StatelessWidget {
  final Product product;
  final Shop cheapestShop;
  final VoidCallback onAddToCart;
  final VoidCallback onToggleFavorite;
  final VoidCallback onViewShops;

  const ProductCard({
    super.key,
    required this.product,
    required this.cheapestShop,
    required this.onAddToCart,
    required this.onToggleFavorite,
    required this.onViewShops,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image with Overlays
          Stack(
            children: [
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  image: DecorationImage(
                    image: NetworkImage(product.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Shop Count Badge
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blue.withAlpha(230), // Replaced withAlpha instead of withOpacity
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.store_mall_directory, size: 12, color: Colors.white),
                      const SizedBox(width: 4),
                      Text(
                        '${product.shops.length} stores',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Favorite Button
              Positioned(
                top: 8,
                right: 8,
                child: IconButton(
                  icon: Icon(
                    product.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: product.isFavorite ? Colors.red : Colors.white,
                  ),
                  onPressed: onToggleFavorite,
                ),
              ),
            ],
          ),
          
          // Product Details
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  product.category,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 8),
                
                // Best Price Info
                Row(
                  children: [
                    const Icon(Icons.price_check, size: 16, color: Colors.green),
                    const SizedBox(width: 4),
                    Text(
                      'Best: \$${cheapestShop.discountedPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    if (cheapestShop.hasDiscount)
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Text(
                          'Save ${cheapestShop.discount}%',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                
                // Shop Name
                Row(
                  children: [
                    const Icon(Icons.store, size: 14, color: Colors.blue),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        cheapestShop.name,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.blue,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                
                // Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: onViewShops,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                        ),
                        child: const Text('Compare'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: onAddToCart,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          backgroundColor: Colors.blue,
                        ),
                        child: const Text('Buy'),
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
  }
}

// ==================== SHOP COMPARISON SCREEN ====================
class ShopComparisonScreen extends StatefulWidget {
  final Product product;

  const ShopComparisonScreen({super.key, required this.product});

  @override
  State<ShopComparisonScreen> createState() => _ShopComparisonScreenState();
}

class _ShopComparisonScreenState extends State<ShopComparisonScreen> {
  Shop? _selectedShop;
  String _sortBy = 'price';

  @override
  void initState() {
    super.initState();
    if (widget.product.shops.isNotEmpty) {
      _selectedShop = widget.product.shops[0];
    }
  }

  List<Shop> get _sortedShops {
    List<Shop> shops = List.from(widget.product.shops);
    
    switch (_sortBy) {
      case 'price':
        shops.sort((a, b) => a.discountedPrice.compareTo(b.discountedPrice));
        break;
      case 'rating':
        shops.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'delivery':
        shops.sort((a, b) => a.deliveryDays.compareTo(b.deliveryDays));
        break;
    }
    
    return shops;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Compare: ${widget.product.name}'),
      ),
      body: Column(
        children: [
          // Product Summary
          Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: NetworkImage(widget.product.imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.product.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.product.description,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Available in ${widget.product.shops.length} stores',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Sort Options
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Text('Sort by: '),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Price'),
                  selected: _sortBy == 'price',
                  onSelected: (selected) {
                    setState(() {
                      _sortBy = 'price';
                    });
                  },
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Rating'),
                  selected: _sortBy == 'rating',
                  onSelected: (selected) {
                    setState(() {
                      _sortBy = 'rating';
                    });
                  },
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Delivery'),
                  selected: _sortBy == 'delivery',
                  onSelected: (selected) {
                    setState(() {
                      _sortBy = 'delivery';
                    });
                  },
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Shops List
          Expanded(
            child: ListView.builder(
              itemCount: _sortedShops.length,
              itemBuilder: (context, index) {
                final shop = _sortedShops[index];
                final isSelected = _selectedShop?.id == shop.id;
                
                return ShopComparisonCard(
                  shop: shop,
                  isSelected: isSelected,
                  onSelect: () {
                    setState(() {
                      _selectedShop = shop;
                    });
                  },
                );
              },
            ),
          ),
          
          // Action Bar
          if (_selectedShop != null)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.grey.shade300)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _selectedShop!.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                        Text(
                          '\$${_selectedShop!.discountedPrice.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                        if (_selectedShop!.hasDiscount)
                          Text(
                            'Save ${_selectedShop!.discount}%',
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                      ],
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context, _selectedShop);
                    },
                    icon: const Icon(Icons.shopping_cart),
                    label: const Text('Add to Cart'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ==================== SHOP COMPARISON CARD ====================
class ShopComparisonCard extends StatelessWidget {
  final Shop shop;
  final bool isSelected;
  final VoidCallback onSelect;

  const ShopComparisonCard({
    super.key,
    required this.shop,
    required this.isSelected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: isSelected ? Colors.blue.shade50 : Colors.white,
      elevation: isSelected ? 3 : 1,
      child: InkWell(
        onTap: onSelect,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Shop Logo
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: NetworkImage(shop.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              
              const SizedBox(width: 16),
              
              // Shop Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          shop.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        if (isSelected)
                          const Icon(Icons.check_circle, color: Colors.green),
                      ],
                    ),
                    
                    const SizedBox(height: 8),
                    
                    // Price Row
                    Row(
                      children: [
                        Text(
                          '\$${shop.discountedPrice.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (shop.hasDiscount)
                          Text(
                            '\$${shop.price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        const Spacer(),
                        Chip(
                          label: Text('${shop.deliveryDays} days'),
                          backgroundColor: shop.deliveryDays <= 2 
                              ? Colors.green.shade100 
                              : Colors.orange.shade100,
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 8),
                    
                    // Rating and Shipping
                    Row(
                      children: [
                        // Rating
                        Row(
                          children: [
                            const Icon(Icons.star, size: 16, color: Colors.amber),
                            const SizedBox(width: 4),
                            Text(
                              shop.rating.toString(),
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        
                        const SizedBox(width: 16),
                        
                        // Shipping
                        Row(
                          children: [
                            Icon(
                              Icons.local_shipping,
                              size: 16,
                              color: shop.freeShipping ? Colors.green : Colors.grey,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              shop.freeShipping ? 'Free' : '\$5.99',
                              style: TextStyle(
                                color: shop.freeShipping ? Colors.green : Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(width: 16),
                        
                        // Stock
                        Row(
                          children: [
                            const Icon(Icons.inventory, size: 16, color: Colors.blue),
                            const SizedBox(width: 4),
                            Text(
                              '${shop.stock} left',
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 4),
                    
                    // Return Policy
                    Row(
                      children: [
                        const Icon(Icons.assignment_return, size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          'Return: ${shop.returnPolicy}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== CART SCREEN ====================
class CartScreen extends StatefulWidget {
  final List<CartItem> cartItems;
  
  const CartScreen({super.key, required this.cartItems});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void _updateQuantity(int index, int newQuantity) {
    setState(() {
      if (newQuantity <= 0) {
        widget.cartItems.removeAt(index);
      } else {
        widget.cartItems[index].quantity = newQuantity;
      }
    });
  }

  void _removeItem(int index) {
    setState(() {
      widget.cartItems.removeAt(index);
    });
  }

  double get _subtotal {
    return widget.cartItems.fold(
      0,
      (sum, item) => sum + item.totalPrice,
    );
  }

  double get _shipping {
    final hasFreeShipping = widget.cartItems.any((item) => item.shop.freeShipping);
    return hasFreeShipping ? 0 : 5.99;
  }

  double get _tax => _subtotal * 0.08;
  double get _total => _subtotal + _shipping + _tax;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Cart'),
      ),
      body: Column(
        children: [
          Expanded(
            child: widget.cartItems.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'Your cart is empty',
                          style: TextStyle(fontSize: 20, color: Colors.grey),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Add products to get started',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: widget.cartItems.length,
                    itemBuilder: (context, index) {
                      final cartItem = widget.cartItems[index];
                      return CartItemWidget(
                        cartItem: cartItem,
                        onUpdateQuantity: (newQuantity) =>
                            _updateQuantity(index, newQuantity),
                        onRemove: () => _removeItem(index),
                      );
                    },
                  ),
          ),
          
          // Checkout Summary
          if (widget.cartItems.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.grey.shade300)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildSummaryRow('Subtotal', _subtotal),
                  _buildSummaryRow('Shipping', _shipping),
                  _buildSummaryRow('Tax (8%)', _tax),
                  const Divider(height: 20),
                  _buildSummaryRow('Total', _total, isTotal: true),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        // Checkout logic here
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: const Text(
                        'PROCEED TO CHECKOUT',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: isTotal ? 20 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.green : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== CART ITEM WIDGET ====================
class CartItemWidget extends StatelessWidget {
  final CartItem cartItem;
  final Function(int) onUpdateQuantity;
  final VoidCallback onRemove;

  const CartItemWidget({
    super.key,
    required this.cartItem,
    required this.onUpdateQuantity,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Product Image
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: NetworkImage(cartItem.product.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            
            const SizedBox(width: 12),
            
            // Product Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cartItem.product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  const SizedBox(height: 4),
                  
                  // Shop Info
                  Row(
                    children: [
                      const Icon(Icons.store, size: 14, color: Colors.blue),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          cartItem.shop.name,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.blue,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Price and Quantity
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '\$${cartItem.shop.discountedPrice.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          if (cartItem.shop.hasDiscount)
                            Text(
                              'Save ${cartItem.shop.discount}%',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.red,
                              ),
                            ),
                        ],
                      ),
                      
                      // Quantity Controls
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove, size: 18),
                              onPressed: () {
                                onUpdateQuantity(cartItem.quantity - 1);
                              },
                              padding: const EdgeInsets.all(4),
                            ),
                            SizedBox(
                              width: 30,
                              child: Text(
                                cartItem.quantity.toString(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add, size: 18),
                              onPressed: () {
                                onUpdateQuantity(cartItem.quantity + 1);
                              },
                              padding: const EdgeInsets.all(4),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  // Total and Remove
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total: \$${cartItem.totalPrice.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: onRemove,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== FAVORITES SCREEN ====================
class FavoritesScreen extends StatelessWidget {
  final List<Product> favorites;
  
  const FavoritesScreen({super.key, required this.favorites});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites'),
      ),
      body: favorites.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No favorites yet',
                    style: TextStyle(fontSize: 20, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Tap the heart icon to add products',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.7,
              ),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final product = favorites[index];
                final cheapestShop = product.shops.reduce(
                  (a, b) => a.discountedPrice < b.discountedPrice ? a : b
                );
                
                return ProductCard(
                  product: product,
                  cheapestShop: cheapestShop,
                  onAddToCart: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${product.name} added to cart'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  onToggleFavorite: () {
                    // Toggle favorite
                  },
                  onViewShops: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ShopComparisonScreen(product: product),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}