import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'shop_screen.dart';
import 'request_screen.dart';
import 'cart_screen.dart';
import 'order_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Warna sesuai konfigurasi
  final Color _primary = const Color(0xFFEEBD2B);
  final Color _bgLight = const Color(0xFFFDFCF9);
  final Color _bgDark = const Color(0xFF221D10);
  final Color _textDark = const Color(0xFF0F172A);
  final Color _textMuted = const Color(0xFF64748B);
  final Color _softCream = const Color(0xFFF8F4EB);

  // Default Home adalah index 0
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      // ---- APP BAR ----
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
          onPressed: () {
            // Navigasi ke halaman Notifikasi
          },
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

      // ---- BODY ----
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Hero Section (Banner Utama)
            _buildHeroSection(),

            const SizedBox(height: 32),

            // 2. Kategori Lingkaran
            _buildQuickCategories(),

            const SizedBox(height: 48),

            // 3. New Arrivals (Foto 1, 2, 3)
            _buildSectionTitle('New Arrivals', 'Koleksi terbaru minggu ini'),
            const SizedBox(height: 24),
            _buildMinimalProductList(),

            const SizedBox(height: 64),

            // 4. Bespoke / Custom Request
            _buildEditorialCustomOrder(),

            const SizedBox(height: 64),

            // 5. Signature Collection (Foto 4, 5, 6, 7)
            _buildSectionTitle(
              'Our Signature',
              'Karya terlaris pilihan pelanggan',
            ),
            const SizedBox(height: 24),
            _buildSignatureGrid(),
          ],
        ),
      ),

      // ---- BOTTOM NAVIGATION BAR (Disesuaikan dengan Order Screen) ----
      extendBody: true,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.1))),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(top: 12.0, bottom: 8.0),
            child: Row(
              // Menggunakan Expanded agar membagi layar sama rata dan simetris
              children: [
                Expanded(
                  child: _buildNavItem(
                    icon: Icons.home_outlined,
                    label: 'Home',
                    index: 0,
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    icon: Icons.checkroom_outlined,
                    label: 'Shop',
                    index: 1,
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    icon: Icons.content_cut,
                    label: 'Custom',
                    index: 2,
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    icon: Icons.chat_bubble_outline,
                    label: 'Chat',
                    index: 3,
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    icon: Icons.receipt_long,
                    label: 'Order',
                    index: 4,
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    icon: Icons.person_outline,
                    label: 'Profile',
                    index: 5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ==============================
  // WIDGET BUILDER METHODS
  // ==============================

  // 1. Hero Section
  Widget _buildHeroSection() {
    return Container(
      height: 520,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        image: const DecorationImage(
          image: AssetImage('assets/banner1.jpg'),
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  _bgDark.withOpacity(0.9),
                  _bgDark.withOpacity(0.3),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _primary.withOpacity(0.2),
                    border: Border.all(color: _primary.withOpacity(0.5)),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'SUMMER 2026',
                    style: GoogleFonts.inter(
                      color: _primary,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                      fontSize: 10,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Eksklusivitas dalam setiap jahitan.',
                  style: GoogleFonts.newsreader(
                    color: Colors.white,
                    fontSize: 36,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w400,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: 300,
                  child: Text(
                    'Temukan keanggunan sejati melalui koleksi butik pilihan yang dirancang khusus untuk Anda.',
                    style: GoogleFonts.inter(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primary,
                    foregroundColor: _bgDark,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    'SHOP NEW COLLECTION',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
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

  // Helper untuk Judul Section
  Widget _buildSectionTitle(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.newsreader(
              color: _textDark,
              fontSize: 28,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: GoogleFonts.inter(color: _textMuted, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // 2. Kategori Quick Links
  Widget _buildQuickCategories() {
    List<Map<String, dynamic>> categories = [
      {'icon': Icons.diamond_outlined, 'name': 'Luxury'},
      {'icon': Icons.checkroom, 'name': 'Dress'},
      {'icon': Icons.spa_outlined, 'name': 'Casual'},
      {'icon': Icons.card_giftcard, 'name': 'Bridal'},
      {'icon': Icons.more_horiz, 'name': 'View All'},
    ];

    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _primary.withOpacity(0.3),
                      width: 1,
                    ),
                    color: Colors.white,
                  ),
                  child: Icon(
                    categories[index]['icon'],
                    color: _textDark,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  categories[index]['name'],
                  style: GoogleFonts.inter(
                    color: _textDark,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // 3. New Arrivals
  Widget _buildMinimalProductList() {
    List<Map<String, dynamic>> products = [
      {
        'name': 'Amara Silk Gown',
        'price': 'Rp 1.850.000',
        'image': 'assets/foto1.jpg',
      },
      {
        'name': 'Luna Floral Midi',
        'price': 'Rp 1.250.000',
        'image': 'assets/foto2.jpg',
      },
      {
        'name': 'Bianca White',
        'price': 'Rp 950.000',
        'image': 'assets/foto3.jpg',
      },
    ];

    return SizedBox(
      height: 400,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: SizedBox(
              width: 260,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: _softCream,
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: AssetImage(products[index]['image']),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 12,
                            right: 12,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.7),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.favorite_border,
                                color: _textDark,
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    products[index]['name'],
                    style: GoogleFonts.newsreader(
                      color: _textDark,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    products[index]['price'],
                    style: GoogleFonts.inter(color: _textMuted, fontSize: 14),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // 4. Custom Order
  Widget _buildEditorialCustomOrder() {
    return Container(
      width: double.infinity,
      color: _softCream,
      padding: const EdgeInsets.symmetric(vertical: 48.0, horizontal: 24.0),
      child: Column(
        children: [
          Icon(Icons.content_cut, color: _primary, size: 32),
          const SizedBox(height: 20),
          Text(
            'Bespoke Tailoring',
            textAlign: TextAlign.center,
            style: GoogleFonts.newsreader(
              color: _textDark,
              fontSize: 32,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Wujudkan gaun impian Anda dengan layanan jahit kustom kami. Dirancang khusus untuk membalut keindahan presisi tubuh Anda.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: _textMuted,
              fontSize: 14,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 32),
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.only(bottom: 4),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: _textDark, width: 1.5),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'REQUEST SEKARANG',
                    style: GoogleFonts.inter(
                      color: _textDark,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.arrow_forward_ios, size: 12, color: _textDark),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 5. Signature Grid
  Widget _buildSignatureGrid() {
    List<Map<String, dynamic>> gridProducts = [
      {
        'name': 'Zoya Dress',
        'price': 'Rp 1.100.000',
        'image': 'assets/foto4.jpg',
      },
      {
        'name': 'Celine Set',
        'price': 'Rp 1.450.000',
        'image': 'assets/foto5.jpg',
      },
      {
        'name': 'Ruby Gown',
        'price': 'Rp 2.100.000',
        'image': 'assets/foto6.jpg',
      },
      {
        'name': 'Dior Blouse',
        'price': 'Rp 850.000',
        'image': 'assets/foto7.jpg',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.55,
          crossAxisSpacing: 16,
          mainAxisSpacing: 24,
        ),
        itemCount: gridProducts.length,
        itemBuilder: (context, index) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: AssetImage(gridProducts[index]['image']),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                gridProducts[index]['name'],
                style: GoogleFonts.newsreader(
                  color: _textDark,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                gridProducts[index]['price'],
                style: GoogleFonts.inter(color: _textMuted, fontSize: 13),
              ),
            ],
          );
        },
      ),
    );
  }

  // --- HELPER UNTUK BOTTOM NAVIGATION ---

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        if (_selectedIndex == index) return;

        setState(() {
          _selectedIndex = index;
        });

        // Routing Navigasi
        if (index == 0) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        } else if (index == 1) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const ShopScreen()),
          );
        } else if (index == 2) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const RequestScreen()),
          );
        } else if (index == 4) {
          // Index 4 sekarang untuk OrderScreen
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const OrderScreen()),
          );
        }
      },
      child: Container(
        color: Colors.transparent, // Memperbesar area tap
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 24, // Dikecilkan sedikit agar 6 menu muat dengan sempurna
              color: isSelected ? _primary : _textMuted.withOpacity(0.5),
            ),
            const SizedBox(height: 4),
            Text(
              label.toUpperCase(),
              style: GoogleFonts.inter(
                fontSize: 9, // Font sedikit dikecilkan agar rapi
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
                color: isSelected ? _primary : _textMuted.withOpacity(0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
