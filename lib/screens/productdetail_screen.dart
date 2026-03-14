import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'cart_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  _ProductDetailScreenState createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final Color _primary = const Color(0xFFEEBD2B);
  final Color _bgLight = const Color(0xFFF8F7F6);
  final Color _textDark = const Color(0xFF33312E);
  final Color _textMuted = const Color(0xFF94A3B8);
  final Color _creamDark = const Color(0xFFE5E1D8);

  int _quantity = 1;
  String _selectedSize = 'M';
  int _selectedColorIndex = 0;

  // --- STATE UNTUK SLIDER GAMBAR ---
  int _currentImageIndex = 0;
  final PageController _pageController = PageController();

  // Daftar gambar produk
  final List<String> _productImages = [
    'assets/foto1.jpg',
    'assets/foto2.jpg',
    'assets/foto3.jpg',
    'assets/foto4.jpg',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      appBar: AppBar(
        backgroundColor: _bgLight.withOpacity(0.9),
        elevation: 0,
        scrolledUnderElevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: _primary.withOpacity(0.1), height: 1.0),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: _textDark, size: 24),
          onPressed: () {
            Navigator.pop(context); 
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

      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Main Hero Image (BISA DIGESER)
            AspectRatio(
              aspectRatio: 3 / 4,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // PAGEVIEW UNTUK SLIDER
                  PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() {
                        _currentImageIndex = index;
                      });
                    },
                    itemCount: _productImages.length,
                    itemBuilder: (context, index) {
                      return Image.asset(_productImages[index], fit: BoxFit.cover);
                    },
                  ),
                  // Gradient hitam di bawah
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    height: 100,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [Colors.black.withOpacity(0.4), Colors.transparent],
                        ),
                      ),
                    ),
                  ),
                  // Dots indicator (Dinamis mengikuti halaman)
                  Positioned(
                    bottom: 20,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        _productImages.length,
                        (index) => _buildDot(index == _currentImageIndex),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 2. Thumbnails (Foto 1 sampai 4) - BISA DIKLIK
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(
                    _productImages.length,
                    (index) => _buildThumbnail(_productImages[index], index),
                  ),
                ),
              ),
            ),

            // 3. Title & Price
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Silk Gamis Luxe',
                          style: GoogleFonts.newsreader(color: _textDark, fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Rp 1.800.000',
                          style: GoogleFonts.newsreader(color: _primary, fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, color: _primary, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          'IN STOCK',
                          style: GoogleFonts.inter(color: _primary, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 4. Color & Fabric
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'COLOR & FABRIC',
                    style: GoogleFonts.inter(color: _textMuted, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _buildColorOption('Champagne', const Color(0xFFE7D1B1), 0),
                      const SizedBox(width: 16),
                      _buildColorOption('Rose Gold', const Color(0xFFB76E79), 1),
                      const SizedBox(width: 16),
                      _buildColorOption('Midnight', const Color(0xFF191970), 2),
                    ],
                  ),
                ],
              ),
            ),

            // 5. Select Size
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'SELECT SIZE',
                        style: GoogleFonts.inter(color: _textMuted, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                      ),
                      Text(
                        'Size Guide',
                        style: GoogleFonts.inter(color: _primary, fontSize: 12, fontWeight: FontWeight.bold, decoration: TextDecoration.underline),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildSizeOption('S'),
                      _buildSizeOption('M'),
                      _buildSizeOption('L'),
                      _buildSizeOption('XL'),
                      _buildCustomSizeOption(),
                    ],
                  ),
                ],
              ),
            ),

            // 6. Quantity
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                border: Border.symmetric(horizontal: BorderSide(color: _creamDark.withOpacity(0.3))),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'QUANTITY',
                    style: GoogleFonts.inter(color: _textMuted, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: _creamDark.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove, size: 18),
                          onPressed: () {
                            if (_quantity > 1) setState(() => _quantity--);
                          },
                        ),
                        SizedBox(
                          width: 32,
                          child: Text(
                            '$_quantity',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add, size: 18),
                          onPressed: () {
                            setState(() => _quantity++);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 7. Accordions (Description & Care)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  ExpansionTile(
                    title: Text('Product Description', style: GoogleFonts.newsreader(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
                    iconColor: _primary,
                    collapsedIconColor: _textDark,
                    tilePadding: EdgeInsets.zero,
                    childrenPadding: const EdgeInsets.only(bottom: 16),
                    children: [
                      Text(
                        'Exclusively crafted from the finest mulberry silk, this abaya features a fluid silhouette that dances with every movement. Hand-finished hems and a discreet gold-thread embroidery along the cuffs.',
                        style: GoogleFonts.newsreader(color: _textMuted, fontSize: 14, fontStyle: FontStyle.italic, height: 1.5),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: Text('Care Instructions', style: GoogleFonts.newsreader(fontSize: 18, fontWeight: FontWeight.bold, color: _textDark)),
                    iconColor: _primary,
                    collapsedIconColor: _textDark,
                    tilePadding: EdgeInsets.zero,
                    children: [
                      Text(
                        'Dry clean only. Do not bleach. Iron on low heat.',
                        style: GoogleFonts.newsreader(color: _textMuted, fontSize: 14, fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 8. Reviews
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16.0),
              margin: const EdgeInsets.only(top: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Customer Reviews', style: GoogleFonts.newsreader(fontSize: 24, fontWeight: FontWeight.bold, color: _textDark)),
                      Row(
                        children: [
                          Text('4.9', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: _primary)),
                          const SizedBox(width: 4),
                          Icon(Icons.star, color: _primary, size: 16),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildReviewCard('SF', 'Siti Fatimah', '2 days ago', 'Kainnya sangat mewah, jahitan rapi! Sangat nyaman dipakai untuk acara formal.'),
                  const SizedBox(height: 16),
                  _buildReviewCard('AH', 'Aisyah Humaira', '1 week ago', 'Warna Champagne-nya sangat elegan. Request custom size saya dikerjakan dengan sangat presisi.'),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: _primary.withOpacity(0.5)),
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text('View All 48 Reviews', style: GoogleFonts.inter(color: _primary, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          border: Border(top: BorderSide(color: _creamDark.withOpacity(0.3))),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
        ),
        child: SafeArea(
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.shopping_bag_outlined, color: _primary),
                  label: Text('Add to Cart', style: GoogleFonts.inter(color: _primary, fontWeight: FontWeight.bold)),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: BorderSide(color: _primary, width: 2),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 1,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text('Buy Now', style: GoogleFonts.inter(color: _textDark, fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---- HELPER WIDGETS ----

  Widget _buildDot(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: isActive ? 24 : 8, // Pill shape untuk yang aktif
      decoration: BoxDecoration(
        color: isActive ? _primary : Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  Widget _buildThumbnail(String imagePath, int index) {
    bool isSelected = _currentImageIndex == index;
    return GestureDetector(
      onTap: () {
        // Ketika thumbnail diklik, pindahkan PageView ke gambar tersebut
        _pageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 12),
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: isSelected ? Border.all(color: _primary, width: 2) : Border.all(color: Colors.transparent, width: 2),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
        ),
        // Memberi efek agak gelap jika tidak dipilih
        child: isSelected ? null : Container(
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.3),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    );
  }

  // ... (Sisa fungsi _buildColorOption, _buildSizeOption, dll tetap sama)

  Widget _buildColorOption(String label, Color color, int index) {
    bool isSelected = _selectedColorIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedColorIndex = index),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: isSelected ? _primary : Colors.transparent, width: 2),
            ),
            child: CircleAvatar(backgroundColor: color, radius: 20),
          ),
          const SizedBox(height: 6),
          Text(
            label.toUpperCase(),
            style: GoogleFonts.inter(
              color: isSelected ? _primary : _textMuted,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSizeOption(String size) {
    bool isSelected = _selectedSize == size;
    return GestureDetector(
      onTap: () => setState(() => _selectedSize = size),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? _primary : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: isSelected ? _primary : _creamDark.withOpacity(0.5)),
        ),
        child: Text(
          size,
          style: GoogleFonts.inter(
            color: isSelected ? Colors.white : _textDark,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildCustomSizeOption() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: _primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: _primary.withOpacity(0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.edit, size: 14, color: _primary),
          const SizedBox(width: 4),
          Text(
            'Custom',
            style: GoogleFonts.inter(color: _primary, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard(String initials, String name, String time, String review) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(backgroundColor: _primary.withOpacity(0.2), child: Text(initials, style: TextStyle(color: _primary, fontWeight: FontWeight.bold))),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 14)),
                    Row(
                      children: List.generate(5, (index) => Icon(Icons.star, color: _primary, size: 12)),
                    ),
                  ],
                ),
              ],
            ),
            Text(time, style: GoogleFonts.inter(color: _textMuted, fontSize: 10, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          '"$review"',
          style: GoogleFonts.newsreader(color: _textDark.withOpacity(0.8), fontSize: 14, fontStyle: FontStyle.italic),
        ),
      ],
    );
  }
}