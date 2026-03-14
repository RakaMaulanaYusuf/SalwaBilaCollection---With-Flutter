import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  final Color _primary = const Color(0xFFEEBD2B);
  final Color _bgLight = const Color(0xFFF8F7F6);
  final Color _textDark = const Color(0xFF0F172A);
  final Color _textMuted = const Color(0xFF64748B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.9),
        elevation: 0,
        scrolledUnderElevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: Colors.grey.withOpacity(0.1), height: 1.0),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: _textDark, size: 24),
          onPressed: () => Navigator.pop(context), // Kembali ke Cart
        ),
        title: Text(
          'Checkout',
          style: GoogleFonts.inter(color: _textDark, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Delivery Address
                  _buildSectionHeader('DELIVERY ADDRESS', onEdit: () {}),
                  _buildAddressCard(),
                  const SizedBox(height: 32),

                  // 2. Delivery Method
                  _buildSectionHeader('DELIVERY METHOD'),
                  _buildDeliveryMethodCard(),
                  const SizedBox(height: 32),

                  // 3. Payment Method (Hanya COD)
                  _buildSectionHeader('PAYMENT METHOD'),
                  _buildCODPaymentCard(),
                  const SizedBox(height: 32),

                  // 4. Notes to Seller
                  _buildSectionHeader('NOTES TO SELLER'),
                  _buildNotesArea(),
                  const SizedBox(height: 32),

                  // 5. Order Summary Inner
                  _buildInnerSummary(),
                ],
              ),
            ),
          ),
          
          // Fixed Bottom Action Bar
          _buildPlaceOrderBar(),
        ],
      ),
    );
  }

  // --- Widget Helpers ---

  Widget _buildSectionHeader(String title, {VoidCallback? onEdit}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(color: _textMuted, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2),
          ),
          if (onEdit != null)
            InkWell(
              onTap: onEdit,
              child: Text('Edit', style: GoogleFonts.inter(color: _primary, fontSize: 14, fontWeight: FontWeight.w600)),
            ),
        ],
      ),
    );
  }

  Widget _buildAddressCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _bgLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(color: _primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(Icons.location_on, color: _primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Home Office', style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: _textDark, fontSize: 16)),
                const SizedBox(height: 4),
                Text(
                  'Jl. Pemuda No. 12, Sekayu\nSemarang Tengah, 50132',
                  style: GoogleFonts.inter(color: _textMuted, height: 1.5, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryMethodCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _primary, width: 2),
      ),
      child: Row(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(color: _primary, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.local_shipping, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Store Courier (Exclusive)', style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: _textDark, fontSize: 15)),
                Text('Handled directly by Salwabila team', style: GoogleFonts.inter(color: _textMuted, fontSize: 12)),
              ],
            ),
          ),
          Icon(Icons.check_circle, color: _primary),
        ],
      ),
    );
  }

  // Desain Spesial untuk Metode Pembayaran COD
  Widget _buildCODPaymentCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _primary.withOpacity(0.5)),
        boxShadow: [
          BoxShadow(color: _primary.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(color: _bgLight, borderRadius: BorderRadius.circular(12)),
            // Menggunakan icon uang/cash
            child: Icon(Icons.payments, color: _textDark.withOpacity(0.7)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Cash on Delivery (COD)', style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: _textDark, fontSize: 15)),
                Text('Bayar tunai di tempat saat barang tiba', style: GoogleFonts.inter(color: _textMuted, fontSize: 12)),
              ],
            ),
          ),
          // Radio button custom (selalu aktif)
          Container(
            height: 20,
            width: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: _primary, width: 6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesArea() {
    return TextField(
      maxLines: 3,
      style: GoogleFonts.inter(fontSize: 14),
      decoration: InputDecoration(
        hintText: 'E.g. Custom length adjustment, preferred gift wrap...',
        hintStyle: GoogleFonts.inter(color: Colors.grey.shade400),
        filled: true,
        fillColor: _bgLight,
        contentPadding: const EdgeInsets.all(16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _primary),
        ),
      ),
    );
  }

  Widget _buildInnerSummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _bgLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Order Summary', style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 18, color: _textDark)),
          const SizedBox(height: 16),
          _summaryRow('Subtotal (2 items)', 'Rp 4.050.000'),
          const SizedBox(height: 8),
          _summaryRow('Delivery Fee', 'Rp 25.000'),
          const SizedBox(height: 8),
          _summaryRow('Customization Fee', 'Rp 0'),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Divider(color: Colors.grey.shade300),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Amount', style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16, color: _textDark)),
              Text('Rp 4.075.000', style: GoogleFonts.inter(fontWeight: FontWeight.w900, fontSize: 20, color: _primary)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: GoogleFonts.inter(color: _textMuted, fontSize: 14)),
        Text(value, style: GoogleFonts.inter(color: _textDark, fontWeight: FontWeight.w500, fontSize: 14)),
      ],
    );
  }

  Widget _buildPlaceOrderBar() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.1))),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                // Logika proses order
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _primary,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Place Order (COD)', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'By clicking "Place Order", you agree to pay in cash upon delivery.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(color: _textMuted, fontSize: 11),
          ),
        ],
      ),
    );
  }
}