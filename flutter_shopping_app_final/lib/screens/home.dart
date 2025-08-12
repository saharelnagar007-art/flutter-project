import 'package:flutter/material.dart';
import '../localization/app_localizations.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _featuredProducts = [
    {
      'image': 'https://picsum.photos/600/300?random=20',
      'title': 'Summer Collection',
      'subtitle': 'Up to 50% off on selected items',
    },
    {
      'image': 'https://picsum.photos/600/300?random=21',
      'title': 'New Arrivals',
      'subtitle': 'Discover the latest trends',
    },
    {
      'image': 'https://picsum.photos/600/300?random=22',
      'title': 'Best Sellers',
      'subtitle': 'Most popular items this month',
    },
  ];

  final List<Map<String, String>> _products = [
    {
      'title': 'Wireless Bluetooth Headphones',
      'image': 'https://picsum.photos/200?random=1',
      'price': '\$89.99',
    },
    {
      'title': 'Smart Fitness Watch',
      'image': 'https://picsum.photos/200?random=2',
      'price': '\$199.99',
    },
    {
      'title': 'Portable Phone Charger',
      'image': 'https://picsum.photos/200?random=3',
      'price': '\$29.99',
    },
    {
      'title': 'Wireless Gaming Mouse',
      'image': 'https://picsum.photos/200?random=4',
      'price': '\$59.99',
    },
    {
      'title': 'USB-C Hub Adapter',
      'image': 'https://picsum.photos/200?random=5',
      'price': '\$39.99',
    },
    {
      'title': 'Bluetooth Speaker',
      'image': 'https://picsum.photos/200?random=6',
      'price': '\$79.99',
    },
  ];

  final List<Map<String, String>> _hotOffers = [
    {
      'title': 'Flash Sale',
      'image': 'https://picsum.photos/400/120?random=10',
      'description': 'Get up to 70% off on electronics! Limited time offer.',
    },
    {
      'title': 'Buy 2 Get 1 Free',
      'image': 'https://picsum.photos/400/120?random=11',
      'description': 'Special deal on fashion items. Mix and match your favorites!',
    },
    {
      'title': 'Free Shipping',
      'image': 'https://picsum.photos/400/120?random=12',
      'description': 'Free shipping on all orders over \$50. No minimum required!',
    },
    {
      'title': 'Weekend Special',
      'image': 'https://picsum.photos/400/120?random=13',
      'description': 'Extra 20% off on home & garden items this weekend only.',
    },
    {
      'title': 'New Customer Bonus',
      'image': 'https://picsum.photos/400/120?random=14',
      'description': 'First-time shoppers get 15% off their entire purchase!',
    },
  ];

  @override
  void initState() {
    super.initState();
    // Auto-scroll featured products
    Future.delayed(const Duration(seconds: 3), _autoScroll);
  }

  void _autoScroll() {
    if (mounted) {
      setState(() {
        _currentPage = (_currentPage + 1) % _featuredProducts.length;
      });
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      Future.delayed(const Duration(seconds: 3), _autoScroll);
    }
  }

  void _addToCart(String productName) {
    final loc = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '${loc.t('addToCart')}: $productName',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          loc.t('ourProducts'),
          style: const TextStyle(
            fontFamily: 'Suwannaphum',
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Shopping cart feature coming soon!'),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Featured Products PageView
            SizedBox(
              height: 220,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _featuredProducts.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final product = _featuredProducts[index];
                  return Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Stack(
                        children: [
                          Image.network(
                            product['image']!,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.7),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 16,
                            left: 16,
                            right: 16,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product['title']!,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  product['subtitle']!,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            // Page indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _featuredProducts.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentPage == index
                        ? Colors.blue
                        : Colors.grey.withOpacity(0.5),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Products Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Featured Products',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                  fontFamily: 'Suwannaphum',
                ),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: _products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final product = _products[index];
                  return ProductCard(
                    title: product['title']!,
                    imageUrl: product['image']!,
                    price: product['price'],
                    onAdd: () => _addToCart(product['title']!),
                  );
                },
              ),
            ),
            const SizedBox(height: 32),
            // Hot Offers Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                loc.t('hotOffers'),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                  fontFamily: 'Suwannaphum',
                ),
              ),
            ),
            const SizedBox(height: 12),
            ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: _hotOffers.length,
              itemBuilder: (context, index) {
                final offer = _hotOffers[index];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.horizontal(
                            left: Radius.circular(12),
                          ),
                          child: Image.network(
                            offer['image']!,
                            width: 120,
                            height: 100,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 120,
                                height: 100,
                                color: Colors.grey[200],
                                child: const Icon(
                                  Icons.local_offer,
                                  size: 40,
                                  color: Colors.grey,
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  offer['title']!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  offer['description']!,
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 14,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey[400],
                            size: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
