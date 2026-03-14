import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'review_screen.dart';
import 'cart_screen.dart';
import 'bottom_nav_bar.dart'; // ← hanya ini yang dipakai untuk nav

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  _OrderScreenState createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final Color _primary = const Color(0xFFECC813);
  final Color _bgLight = const Color(0xFFF8F8F6);
  final Color _textDark = const Color(0xFF221F10);
  final Color _textMuted = const Color(0xFF64748B);

  int _selectedTabIndex = 4;

  // ↓ _bottomNavIndex dan _buildNavItem() DIHAPUS

  final List<String> _tabs = [
    'Diproses',
    'Dikirim',
    'Belum Lunas',
    'Lunas',
    'Nilai Produk',
    'Selesai',
  ];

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
          _buildTabs(),
          Expanded(child: _buildTabContent()),
        ],
      ),

      // ─── BOTTOM NAV — cukup 1 baris ini ────────────────────────────────────
      bottomNavigationBar: const BottomNavBar(currentIndex: 4),
    );
  }

  // ==============================
  // WIDGET BUILDER METHODS
  // ==============================

  Widget _buildTabs() {
    return Container(
      decoration: BoxDecoration(
        color: _bgLight,
        border: Border(bottom: BorderSide(color: _primary.withOpacity(0.1))),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(_tabs.length, (index) {
            bool isSelected = _selectedTabIndex == index;
            return GestureDetector(
              onTap: () => setState(() => _selectedTabIndex = index),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: isSelected ? _primary : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
                child: Text(
                  _tabs[index],
                  style: GoogleFonts.inter(
                    color: isSelected ? _primary : _textMuted,
                    fontSize: 14,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    if (_selectedTabIndex == 2) return _buildBelumLunasContent();
    if (_selectedTabIndex == 4) return _buildNilaiProdukContent();
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 64,
            color: _textMuted.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'Belum ada pesanan di tab ini.',
            style: GoogleFonts.inter(color: _textMuted),
          ),
        ],
      ),
    );
  }

  Widget _buildBelumLunasContent() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 16.0),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _primary.withOpacity(0.2)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline, color: _primary, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Please complete your payment before the timer expires to avoid automatic cancellation.',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    height: 1.5,
                    color: _textDark,
                  ),
                ),
              ),
            ],
          ),
        ),
        _buildPaymentOrderCard(
          id: '#SC-2024-88291',
          date: 'May 24, 2024',
          title: 'Custom Emerald Lace Abaya',
          details: 'Size: M | Color: Forest Green\nQty: 1',
          price: 'Rp 1.450.000',
          image: 'assets/foto4.jpg',
        ),
      ],
    );
  }

  Widget _buildNilaiProdukContent() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildReviewOrderCard(
          id: '#SC-2024-88102',
          date: 'May 20, 2024',
          title: 'Gamis Silk Premium \'Aaliyah\'',
          details: 'Size: Custom XL | Color: Gold Dust\nQty: 1',
          price: 'Rp 1.800.000',
          image: 'assets/foto1.jpg',
        ),
      ],
    );
  }

  Widget _buildPaymentOrderCard({
    required String id,
    required String date,
    required String title,
    required String details,
    required String price,
    required String image,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ORDER ID',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      color: _textMuted,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                  ),
                  Text(
                    id,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Waiting for Payment',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      color: _primary,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                  ),
                  Text(
                    date,
                    style: GoogleFonts.inter(fontSize: 12, color: _textMuted),
                  ),
                ],
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(),
          ),
          Row(
            children: [
              Container(
                height: 96,
                width: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: AssetImage(image),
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
                      title,
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      details,
                      style: GoogleFonts.inter(color: _textMuted, fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      price,
                      style: GoogleFonts.newsreader(
                        color: _primary,
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.payments, color: Colors.white),
            label: Text(
              'Pay Now',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: _primary,
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewOrderCard({
    required String id,
    required String date,
    required String title,
    required String details,
    required String price,
    required String image,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ORDER ID',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      color: _textMuted,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                    ),
                  ),
                  Text(
                    id,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Text(
                'Order Received',
                style: GoogleFonts.inter(
                  fontSize: 10,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(),
          ),
          Row(
            children: [
              Container(
                height: 96,
                width: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: AssetImage(image),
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
                      title,
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      details,
                      style: GoogleFonts.inter(color: _textMuted, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ReviewScreen()),
              );
            },
            icon: Icon(Icons.star_outline, color: _primary),
            label: Text(
              'Nilai Produk',
              style: GoogleFonts.inter(
                color: _primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: _primary, width: 2),
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
