import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'productdetail_screen.dart';
import 'cart_screen.dart';
import 'bottom_nav_bar.dart'; // ← hanya ini yang dipakai untuk nav

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  _ShopScreenState createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  final Color _primary = const Color(0xFFEEBD2B);
  final Color _bgLight = const Color(0xFFF8F7F6);
  final Color _textDark = const Color(0xFF33312E);
  // final Color _textMuted = const Color(0xFF94A3B8);
  final Color _creamDark = const Color(0xFFE5E1D8);

  int _selectedCategoryIndex = 0;
  final List<String> _categories = ['All', 'Gamis', 'Kaftan', 'Tunik', 'Abaya'];

  // ↓ _selectedIndex dan _buildNavItem() DIHAPUS

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      extendBody: true,

      // ─── APP BAR ─────────────────────────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: _bgLight.withOpacity(0.9),
        elevation: 0,
        scrolledUnderElevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: _primary.withOpacity(0.1), height: 1.0),
        ),
        leading: IconButton(
          icon: Icon(Icons.notifications_none, color: _textDark, size: 28),
          onPressed: () {},
        ),
        title: RichText(
          text: TextSpan(
            style: GoogleFonts.newsreader(
              color: _textDark,
              fontSize: 22,
              fontWeight: FontWeight.w600,
              fontStyle: FontStyle.italic,
              letterSpacing: -0.5,
            ),
            children: [
              const TextSpan(text: 'Salwabila '),
              TextSpan(
                text: 'Collection',
                style: TextStyle(color: _primary),
              ),
            ],
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_bag_outlined, color: _textDark, size: 28),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartScreen()),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),

      // ─── BODY ────────────────────────────────────────────────────────────────
      body: Column(
        children: [
          _buildSearchBar(),
          _buildCategories(),
          Expanded(child: _buildProductGrid()),
        ],
      ),

      // ─── BOTTOM NAV — cukup 1 baris ini ────────────────────────────────────
      bottomNavigationBar: const BottomNavBar(currentIndex: 1),
    );
  }

  // ==============================
  // WIDGET BUILDER METHODS
  // ==============================

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: _creamDark.withOpacity(0.4),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(color: _creamDark.withOpacity(0.2)),
        ),
        child: TextField(
          style: GoogleFonts.newsreader(fontSize: 16, color: _textDark),
          decoration: InputDecoration(
            hintText: 'Find your perfect outfit...',
            hintStyle: GoogleFonts.newsreader(
              color: _textDark.withOpacity(0.4),
              fontSize: 16,
            ),
            prefixIcon: Icon(
              Icons.search,
              color: _textDark.withOpacity(0.6),
              size: 20,
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
          ),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: SizedBox(
        height: 36,
        child: Row(
          children: [
            Expanded(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  bool isSelected = _selectedCategoryIndex == index;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () =>
                          setState(() => _selectedCategoryIndex = index),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? _primary
                              : _creamDark.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(20.0),
                          border: Border.all(
                            color: isSelected
                                ? _primary
                                : _creamDark.withOpacity(0.2),
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          _categories[index],
                          style: GoogleFonts.inter(
                            color: isSelected
                                ? _textDark
                                : _textDark.withOpacity(0.8),
                            fontSize: 14,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              color: _bgLight,
              padding: const EdgeInsets.only(left: 8.0, right: 16.0),
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () {},
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: _creamDark.withOpacity(0.3),
                    shape: BoxShape.circle,
                    border: Border.all(color: _creamDark.withOpacity(0.2)),
                  ),
                  child: Icon(Icons.tune, color: _textDark, size: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductGrid() {
    List<Map<String, dynamic>> products = [
      {
        'name': 'Silk Gamis Luxe',
        'price': 'Rp 1.800.000',
        'image': 'assets/foto1.jpg',
      },
      {
        'name': 'Midnight Kaftan',
        'price': 'Rp 2.250.000',
        'image': 'assets/foto2.jpg',
      },
      {
        'name': 'Pastel Floral Tunik',
        'price': 'Rp 1.275.000',
        'image': 'assets/foto3.jpg',
      },
      {
        'name': 'Sovereign Abaya',
        'price': 'Rp 1.650.000',
        'image': 'assets/foto4.jpg',
      },
      {
        'name': 'Artisan Vest Set',
        'price': 'Rp 2.625.000',
        'image': 'assets/foto5.jpg',
      },
      {
        'name': 'Emerald Velvet Wrap',
        'price': 'Rp 2.175.000',
        'image': 'assets/foto6.jpg',
      },
    ];

    return GridView.builder(
      padding: const EdgeInsets.only(
        left: 16.0,
        right: 16.0,
        bottom: 100.0,
        top: 8.0,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.58,
        crossAxisSpacing: 16,
        mainAxisSpacing: 24,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) => _buildProductCard(products[index]),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    return GestureDetector(
      onTap: () {
        if (product['name'] == 'Silk Gamis Luxe') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ProductDetailScreen(),
            ),
          );
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: _creamDark.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage(product['image']),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.add_shopping_cart,
                        color: _primary,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            product['name'],
            style: GoogleFonts.newsreader(
              color: _textDark,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                product['price'],
                style: GoogleFonts.inter(
                  color: _primary,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Quick Add',
                style: GoogleFonts.inter(
                  color: _textDark.withOpacity(0.4),
                  fontSize: 10,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
