import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'admin_dashboard_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // Warna sesuai dengan konfigurasi Tailwind Anda
  final Color _primary = const Color(0xFFEEBD2B);
  final Color _bgLight = const Color(0xFFF8F7F6);
  final Color _textDark = const Color(0xFF0F172A); // slate-900
  final Color _textLabel = const Color(0xFF1E293B); // slate-800
  final Color _textMuted = const Color(0xFF475569); // slate-600
  final Color _borderColor = const Color(
    0xFFEEBD2B,
  ).withOpacity(0.2); // primary/20

  // State untuk checkbox Terms & Conditions
  bool _agreedToTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: Stack(
        children: [
          // 1. Decorative Element (Ikon Spa besar transparan di kanan atas)
          Positioned(
            top: 40,
            right: 20,
            child: Opacity(
              opacity: 0.1,
              child: Icon(
                Icons.spa_rounded, // Ikon mirip daun/spa
                size: 120,
                color: _primary,
              ),
            ),
          ),

          // 2. Konten Utama
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Logika kembali ke halaman sebelumnya (Login)
                          Navigator.pop(context);
                        },
                        child: const SizedBox(
                          width: 48,
                          height: 48,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Icon(Icons.arrow_back, size: 24),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Create New Account',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.newsreader(
                            color: _textDark,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.15,
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 48,
                      ), // Penyeimbang agar title di tengah
                    ],
                  ),
                ),

                // Form Section (Bisa di-scroll)
                Expanded(
                  child: SingleChildScrollView(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 480),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Hero Image Section
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Container(
                                height: 180,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.0),
                                  color: Colors.grey.shade300,
                                  image: DecorationImage(
                                    image: AssetImage('assets/banner3.jpg'),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                child: const Center(
                                  // Placeholder icon jika gambar belum ada
                                  child: Icon(
                                    Icons.image_outlined,
                                    color: Colors.grey,
                                    size: 40,
                                  ),
                                ),
                              ),
                            ),

                            // Branding / Welcome
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24.0,
                                vertical: 8.0,
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    'Join Salwabila',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.newsreader(
                                      color: _textDark,
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                      height: 1.2,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Become a part of our exclusive collection and enjoy personalized boutique fashion.',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.newsreader(
                                      color: _textMuted,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Form Fields
                            Padding(
                              padding: const EdgeInsets.all(24.0),
                              child: Column(
                                children: [
                                  _buildTextField(
                                    label: 'Full Name',
                                    hintText: 'Enter your full name',
                                    keyboardType: TextInputType.name,
                                  ),
                                  const SizedBox(height: 16),
                                  _buildTextField(
                                    label: 'Email Address',
                                    hintText: 'email@example.com',
                                    keyboardType: TextInputType.emailAddress,
                                  ),
                                  const SizedBox(height: 16),
                                  _buildTextField(
                                    label: 'Phone Number',
                                    hintText:
                                        '+62 (8xx) xxxx-xxxx', // Disesuaikan dengan format lokal
                                    keyboardType: TextInputType.phone,
                                  ),
                                  const SizedBox(height: 16),
                                  _buildTextField(
                                    label: 'Create Password',
                                    hintText: 'Min. 8 characters',
                                    obscureText: true,
                                  ),
                                  const SizedBox(height: 24),

                                  // Terms and Conditions
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 24,
                                        width: 24,
                                        child: Checkbox(
                                          value: _agreedToTerms,
                                          activeColor: _primary,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              4.0,
                                            ),
                                          ),
                                          side: BorderSide(
                                            color: _primary.withOpacity(0.5),
                                          ),
                                          onChanged: (value) {
                                            setState(() {
                                              _agreedToTerms = value ?? false;
                                            });
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: RichText(
                                          text: TextSpan(
                                            style: GoogleFonts.newsreader(
                                              color: _textMuted,
                                              fontSize: 14,
                                              height: 1.4,
                                            ),
                                            children: [
                                              const TextSpan(
                                                text: 'I agree to the ',
                                              ),
                                              TextSpan(
                                                text: 'Terms and Conditions',
                                                style: TextStyle(
                                                  color: _primary,
                                                  fontWeight: FontWeight.bold,
                                                  decoration:
                                                      TextDecoration.underline,
                                                ),
                                                recognizer:
                                                    TapGestureRecognizer()
                                                      ..onTap = () {},
                                              ),
                                              const TextSpan(text: ' and the '),
                                              TextSpan(
                                                text: 'Privacy Policy',
                                                style: TextStyle(
                                                  color: _primary,
                                                  fontWeight: FontWeight.bold,
                                                  decoration:
                                                      TextDecoration.underline,
                                                ),
                                                recognizer:
                                                    TapGestureRecognizer()
                                                      ..onTap = () {},
                                              ),
                                              const TextSpan(text: '.'),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // Action Button
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24.0,
                              ),
                              child: SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: _primary,
                                    foregroundColor: _textDark,
                                    elevation: 2,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12.0),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const AdminDashboardScreen(), // Pastikan nama class di file login_screen.dart adalah LoginScreen
                                      ),
                                      (route) =>
                                          false, // false berarti hapus semua stack
                                    );
                                  },
                                  child: Text(
                                    'Create Account',
                                    style: GoogleFonts.newsreader(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // Back to Login
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 24.0,
                                bottom: 48.0,
                              ),
                              child: Center(
                                child: RichText(
                                  text: TextSpan(
                                    style: GoogleFonts.newsreader(
                                      color: _textMuted,
                                      fontSize: 14,
                                    ),
                                    children: [
                                      const TextSpan(
                                        text: 'Already have an account? ',
                                      ),
                                      TextSpan(
                                        text: 'Back to Login',
                                        style: GoogleFonts.newsreader(
                                          color: _primary,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            Navigator.pop(
                                              context,
                                            ); // Kembali ke halaman login
                                          },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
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

  // Helper Widget untuk semua input text
  Widget _buildTextField({
    required String label,
    required String hintText,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
          child: Text(
            label,
            style: GoogleFonts.newsreader(
              color: _textLabel,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        TextFormField(
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: GoogleFonts.newsreader(fontSize: 16),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: GoogleFonts.newsreader(
              color: const Color(0xFF94A3B8),
            ), // slate-400
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 16.0,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: _borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: _primary, width: 2.0),
            ),
          ),
        ),
      ],
    );
  }
}
