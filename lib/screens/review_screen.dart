import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key});

  @override
  _ReviewScreenState createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final Color _primary = const Color(0xFFECC813);
  final Color _bgLight = const Color(0xFFF8F8F6);
  final Color _textDark = const Color(0xFF221F10);
  final Color _textMuted = const Color(0xFF64748B);

  // State untuk menampung jumlah bintang yang diklik
  int _rating = 0;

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
          onPressed: () => Navigator.pop(context), 
        ),
        title: Text(
          'Tulis Penilaian',
          style: GoogleFonts.inter(color: _textDark, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // 1. Info Produk
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: _primary.withOpacity(0.1)),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: const DecorationImage(
                              image: AssetImage('assets/foto1.jpg'), // Menggunakan foto gamis
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BUTIK EKSKLUSIF', style: GoogleFonts.inter(color: _primary, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                              const SizedBox(height: 4),
                              Text('Gamis Silk Premium \'Aaliyah\'', style: GoogleFonts.inter(color: _textDark, fontWeight: FontWeight.bold, fontSize: 16)),
                              const SizedBox(height: 4),
                              Text('Varian: Gold Dust, Size: Custom XL', style: GoogleFonts.inter(color: _textMuted, fontSize: 12, fontStyle: FontStyle.italic)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // 2. Star Rating
                  Text('Bagaimana kualitas pesanan Anda?', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return IconButton(
                        icon: Icon(
                          index < _rating ? Icons.star : Icons.star_border,
                          color: index < _rating ? _primary : Colors.grey.shade400,
                          size: 48,
                        ),
                        onPressed: () {
                          setState(() {
                            _rating = index + 1;
                          });
                        },
                      );
                    }),
                  ),
                  Text(
                    _getRatingText(),
                    style: GoogleFonts.inter(color: _primary, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 1.0),
                  ),
                  const SizedBox(height: 32),

                  // 3. Testimoni Text Area
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('TESTIMONIAL CANTIK ANDA', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: _textMuted, letterSpacing: 1.0)),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    maxLines: 5,
                    style: GoogleFonts.newsreader(fontSize: 16),
                    decoration: InputDecoration(
                      hintText: 'Ceritakan pengalaman cantikmu dengan koleksi ini...',
                      hintStyle: GoogleFonts.newsreader(color: Colors.grey.shade400, fontStyle: FontStyle.italic),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: _primary.withOpacity(0.2))),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: _primary)),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // 4. Upload Foto (Opsional)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('TAMBAHKAN FOTO ATAU VIDEO', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: _textMuted, letterSpacing: 1.0)),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        height: 96,
                        width: 96,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: _primary.withOpacity(0.5), width: 2, style: BorderStyle.solid),
                          color: _primary.withOpacity(0.05),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.camera_alt_outlined, color: _primary, size: 32),
                            const SizedBox(height: 4),
                            Text('UPLOAD', style: GoogleFonts.inter(color: _primary, fontSize: 10, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tunjukkan bagaimana koleksi Salwabila mempercantik penampilan Anda. Maksimal 3 foto atau 1 video.',
                    style: GoogleFonts.inter(fontSize: 11, color: _textMuted, fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),
          ),

          // 5. Submit Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: _bgLight,
              border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.1))),
            ),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Kembali ke halaman Order setelah selesai menilai
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.send, color: Colors.white, size: 20),
                label: Text('Kirim Penilaian', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primary,
                  elevation: 4,
                  shadowColor: _primary.withOpacity(0.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getRatingText() {
    switch (_rating) {
      case 1: return 'SANGAT BURUK';
      case 2: return 'BURUK';
      case 3: return 'LUMAYAN';
      case 4: return 'MEMUASKAN';
      case 5: return 'SANGAT MEMUASKAN';
      default: return '';
    }
  }
}