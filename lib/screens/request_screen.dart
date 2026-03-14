import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'homepage_screen.dart'; // ← tetap dipakai untuk tombol back fallback
import 'bottom_nav_bar.dart'; // ← untuk nav bar

class RequestScreen extends StatefulWidget {
  const RequestScreen({super.key});

  @override
  _RequestScreenState createState() => _RequestScreenState();
}

class _RequestScreenState extends State<RequestScreen> {
  final Color _primary = const Color(0xFFECCB13);
  final Color _bgLight = const Color(0xFFF8F8F6);
  final Color _textDark = const Color(0xFF0F172A);
  final Color _textMuted = const Color(0xFF64748B);

  String? _selectedMaterial;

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
          icon: Icon(Icons.arrow_back_ios_new, color: _textDark, size: 24),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
              );
            }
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
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),

      // ─── BODY ────────────────────────────────────────────────────────────────
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: 24.0,
          right: 24.0,
          top: 24.0,
          bottom: 120.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Custom Model Request',
              style: GoogleFonts.newsreader(
                color: _textDark,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Design your dream dress with our master tailors.',
              style: GoogleFonts.inter(color: _textMuted, fontSize: 14),
            ),
            const SizedBox(height: 32),
            _buildSectionTitle('Reference Image'),
            const SizedBox(height: 12),
            _buildUploadImageBox(),
            const SizedBox(height: 32),
            _buildSectionTitle('Dress Details'),
            const SizedBox(height: 16),
            _buildTextField(
              label: 'Custom Dress Name',
              hint: 'e.g. Royal Silk Evening Gown',
            ),
            const SizedBox(height: 16),
            _buildMaterialDropdown(),
            const SizedBox(height: 16),
            _buildTextArea(
              label: 'Special Notes',
              hint: 'Describe any specific details or embellishments...',
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSectionTitle('Size Details (cm)'),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.upload_file, color: _primary, size: 18),
                  label: Text(
                    'Upload Size Chart',
                    style: GoogleFonts.inter(
                      color: _primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(50, 30),
                    alignment: Alignment.centerRight,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildSizeGrid(),
            const SizedBox(height: 48),
            _buildSubmitButton(),
          ],
        ),
      ),

      // ─── BOTTOM NAV — cukup 1 baris ini ────────────────────────────────────
      bottomNavigationBar: const BottomNavBar(currentIndex: 2),
    );
  }

  // ==============================
  // WIDGET BUILDER METHODS
  // ==============================

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.newsreader(
        color: _textDark,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildUploadImageBox() {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 32),
        decoration: BoxDecoration(
          color: _primary.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _primary.withOpacity(0.3), width: 2),
        ),
        child: Column(
          children: [
            Icon(Icons.add_a_photo_outlined, color: _primary, size: 40),
            const SizedBox(height: 12),
            Text(
              'Upload Reference Image',
              style: GoogleFonts.inter(
                color: _textDark,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'JPG, PNG up to 10MB',
              style: GoogleFonts.inter(color: _textMuted, fontSize: 12),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: _primary,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                'Select File',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({required String label, required String hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            color: _textDark,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          style: GoogleFonts.inter(fontSize: 15),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.inter(color: Colors.grey.shade400),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: _primary.withOpacity(0.2)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: _primary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMaterialDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Material Preference',
          style: GoogleFonts.inter(
            color: _textDark,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _primary.withOpacity(0.2)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: _selectedMaterial,
              hint: Text(
                'Select fabric type',
                style: GoogleFonts.inter(
                  color: Colors.grey.shade400,
                  fontSize: 15,
                ),
              ),
              icon: Icon(Icons.unfold_more, color: _primary),
              items:
                  [
                        'Pure Silk',
                        'Premium Satin',
                        'French Lace',
                        'Brocade',
                        'Silk Chiffon',
                      ]
                      .map(
                        (v) => DropdownMenuItem(
                          value: v,
                          child: Text(
                            v,
                            style: GoogleFonts.inter(fontSize: 15),
                          ),
                        ),
                      )
                      .toList(),
              onChanged: (val) => setState(() => _selectedMaterial = val),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextArea({required String label, required String hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            color: _textDark,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          maxLines: 4,
          style: GoogleFonts.inter(fontSize: 15),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.inter(color: Colors.grey.shade400),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: _primary.withOpacity(0.2)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: _primary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSizeGrid() {
    return GridView.count(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 2.5,
      children: [
        'Bust',
        'Waist',
        'Hips',
        'Length',
      ].map((l) => _buildSizeInput(l)).toList(),
    );
  }

  Widget _buildSizeInput(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: GoogleFonts.inter(
            color: _textMuted,
            fontWeight: FontWeight.bold,
            fontSize: 10,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 4),
        Expanded(
          child: TextField(
            keyboardType: TextInputType.number,
            style: GoogleFonts.inter(fontSize: 15),
            decoration: InputDecoration(
              hintText: '0',
              hintStyle: GoogleFonts.inter(color: Colors.grey.shade400),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 0,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: _primary.withOpacity(0.2)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: _primary, width: 1.5),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 60,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _primary,
              elevation: 4,
              shadowColor: _primary.withOpacity(0.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Submit Request',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.send_rounded, color: Colors.white, size: 20),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Estimated processing time: 2-3 business days for design review.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: _textMuted,
            fontSize: 12,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}
