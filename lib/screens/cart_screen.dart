import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// Import file checkout
import 'checkout_screen.dart';
import 'shop_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final Color _primary = const Color(0xFFEEBD2B);
  final Color _bgLight = const Color(0xFFF8F7F6);
  final Color _bgDark = const Color(0xFF221D10);
  final Color _textDark = const Color(0xFF0F172A);
  final Color _textMuted = const Color(0xFF64748B);

  // Dummy state kuantitas barang
  int _qtyItem1 = 1;
  int _qtyItem2 = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: _primary.withOpacity(0.1), height: 1.0),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: _textDark, size: 24),
          onPressed: () {
            // LOGIKA KEMBALI (POP) YANG LEBIH AMAN
            if (Navigator.canPop(context)) {
              // Jika ada riwayat halaman, gunakan pop biasa
              Navigator.pop(context);
            } else {
              // Jika riwayat kosong (karena pakai pushReplacement dari Navbar), 
              // paksa kembali ke HomeScreen
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ShopScreen()),
              );
            }
          },
        ),
        title: Text(
          'Salwabila Cart',
          style: GoogleFonts.newsreader(
            color: _textDark,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.delete_sweep, color: _textDark, size: 28),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Item 1 (Pakai foto dari assets)
                  _buildCartItem(
                    image: 'assets/foto1.jpg',
                    title: 'Silk Abaya - Champagne',
                    subtitle: 'Boutique Exclusive',
                    details: 'Size: M | Color: Gold Dust',
                    price: 'Rp 1.800.000',
                    quantity: _qtyItem1,
                    onIncrease: () => setState(() => _qtyItem1++),
                    onDecrease: () => setState(() {
                      if (_qtyItem1 > 1) _qtyItem1--;
                    }),
                  ),
                  const SizedBox(height: 12),
                  
                  // Item 2
                  _buildCartItem(
                    image: 'assets/foto2.jpg',
                    title: 'Embroidered Kaftan',
                    subtitle: 'Hand-stitched Details',
                    details: 'Size: L | Color: Ivory Cream',
                    price: 'Rp 2.250.000',
                    quantity: _qtyItem2,
                    onIncrease: () => setState(() => _qtyItem2++),
                    onDecrease: () => setState(() {
                      if (_qtyItem2 > 1) _qtyItem2--;
                    }),
                  ),
                  const SizedBox(height: 16),

                  // Custom Request Banner
                  _buildCustomRequestBanner(),
                  const SizedBox(height: 24),

                  // Promo Section
                  _buildPromoSection(),
                ],
              ),
            ),
          ),
          // Bottom Summary
          _buildSummaryBottomBar(context),
        ],
      ),
    );
  }

  Widget _buildCartItem({
    required String image,
    required String title,
    required String subtitle,
    required String details,
    required String price,
    required int quantity,
    required VoidCallback onIncrease,
    required VoidCallback onDecrease,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _primary.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar Produk
          Container(
            height: 96,
            width: 96,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Info Produk
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: GoogleFonts.inter(color: _textDark, fontWeight: FontWeight.bold, fontSize: 15),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(Icons.close, color: Colors.grey.shade400, size: 20),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(color: _primary, fontStyle: FontStyle.italic, fontWeight: FontWeight.w600, fontSize: 12),
                ),
                Text(
                  details,
                  style: GoogleFonts.inter(color: _textMuted, fontSize: 11),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      price,
                      style: GoogleFonts.newsreader(color: _textDark, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    // Counter
                    Container(
                      decoration: BoxDecoration(
                        color: _bgLight,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: _primary.withOpacity(0.2)),
                      ),
                      child: Row(
                        children: [
                          InkWell(
                            onTap: onDecrease,
                            child: const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4), child: Icon(Icons.remove, size: 16)),
                          ),
                          Text('$quantity', style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 14)),
                          InkWell(
                            onTap: onIncrease,
                            child: const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4), child: Icon(Icons.add, size: 16)),
                          ),
                        ],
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

  Widget _buildCustomRequestBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _primary.withOpacity(0.3), style: BorderStyle.solid),
      ),
      child: Row(
        children: [
          Icon(Icons.edit_note, color: _primary, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Custom Request?', style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: _textDark)),
                Text('Add measurement or design notes', style: GoogleFonts.inter(fontSize: 12, color: _textMuted)),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: _primary.withOpacity(0.6)),
        ],
      ),
    );
  }

  Widget _buildPromoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Voucher/Promo Code',
          style: GoogleFonts.inter(color: _textDark, fontWeight: FontWeight.w600, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Container(
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _primary.withOpacity(0.3)),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  style: GoogleFonts.inter(),
                  decoration: const InputDecoration(
                    hintText: 'SALWABILA10',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  ),
                ),
              ),
              Container(
                height: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(
                  color: _primary,
                  borderRadius: const BorderRadius.horizontal(right: Radius.circular(11)), // Supaya tidak menutupi border
                ),
                alignment: Alignment.center,
                child: Text(
                  'APPLY',
                  style: GoogleFonts.inter(color: _bgDark, fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryBottomBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 24, left: 24, right: 24, bottom: 32),
      decoration: BoxDecoration(
        color: _bgLight,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, -5)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Subtotal', style: GoogleFonts.inter(color: _textMuted, fontWeight: FontWeight.w500)),
              Text('Rp 4.050.000', style: GoogleFonts.inter(color: _textDark, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Shipping', style: GoogleFonts.inter(color: _textMuted, fontWeight: FontWeight.w500)),
              Text('FREE', style: GoogleFonts.inter(color: _primary, fontWeight: FontWeight.bold)),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: _primary.withOpacity(0.2)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Amount', style: GoogleFonts.inter(color: _textDark, fontWeight: FontWeight.bold, fontSize: 16)),
              Text('Rp 4.050.000', style: GoogleFonts.newsreader(color: _textDark, fontWeight: FontWeight.w900, fontSize: 24)),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton.icon(
              onPressed: () {
                // Navigasi ke halaman Checkout
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CheckoutScreen()),
                );
              },
              icon: const Icon(Icons.payments_outlined, color: Colors.white),
              label: Text(
                'PROCEED TO CHECKOUT',
                style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 4,
                shadowColor: _primary.withOpacity(0.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}