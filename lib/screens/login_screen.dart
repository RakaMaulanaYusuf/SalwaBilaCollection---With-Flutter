import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'register_screen.dart';
import 'homepage_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Warna sesuai dengan konfigurasi Tailwind Anda
  final Color _primary = const Color(0xFFEEBD2B);
  final Color _bgLight = const Color(0xFFFCFAF2);
  final Color _textDark = const Color(0xFF0F172A); // slate-900
  final Color _textMuted = const Color(0xFF64748B); // slate-500
  final Color _borderColor = const Color(0xFFE2E8F0); // slate-200

  bool _isObscured = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: Stack(
        children: [
          // 1. Decorative Background Element (Bulatan blur di kanan atas)
          Positioned(
            top: -96,
            right: -96,
            child: Container(
              width: 256,
              height: 256,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _primary.withOpacity(0.1),
                // Efek blur bayangan
                boxShadow: [
                  BoxShadow(
                    color: _primary.withOpacity(0.1),
                    blurRadius: 100,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),

          // 2. Decorative Background Element (Gradasi di bawah)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height / 3,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    _primary.withOpacity(0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // 3. Konten Utama
          SafeArea(
            child: Column(
              children: [
                // Header / Navigation
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Logika kembali
                        },
                        child: const SizedBox(
                          width: 48,
                          height: 48,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            // child: Icon(Icons.arrow_back_ios_new, size: 20),
                          ),
                        ),
                      ),
                      Expanded(
                        // PERUBAHAN DI SINI: Text diganti menjadi RichText
                        child: RichText(
                          textAlign: TextAlign.center, // Pastikan tetap di tengah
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
                                style: TextStyle(color: _primary), // Warna sekunder/emas
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 48), // Penyeimbang agar title di tengah
                    ],
                  ),
                ),

                // Form Section (Bisa di-scroll)
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: ConstrainedBox(
                      // Membatasi lebar maksimal seperti max-w-[480px] di Tailwind
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 20),
                          
                          // Boutique Logo Section
                          Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _primary.withOpacity(0.1),
                              border: Border.all(
                                color: _primary.withOpacity(0.2),
                                width: 2,
                              ),
                              // Menambahkan gambar logo dari assets di sini
                              image: const DecorationImage(
                                image: AssetImage('assets/logo2-modified.png'),
                                fit: BoxFit.cover, // Akan membuat gambar memenuhi lingkaran dengan rapi
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          
                          Text(
                            'Welcome Back',
                            style: GoogleFonts.playfairDisplay(
                              color: _textDark,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 8),
                          
                          Text(
                            'Sign in to your exclusive account',
                            style: GoogleFonts.inter(
                              color: _textMuted,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 32),

                          // Email Input
                          _buildTextField(
                            label: 'Email or Phone',
                            hintText: 'Enter your email or phone number',
                          ),
                          const SizedBox(height: 16),

                          // Password Input
                          _buildPasswordField(),
                          const SizedBox(height: 24),

                          // Login Button
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _primary,
                                foregroundColor: _textDark,
                                elevation: 8,
                                shadowColor: _primary.withOpacity(0.5),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                              ),
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const HomeScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                'Login',
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Divider
                          Row(
                            children: [
                              Expanded(child: Divider(color: _borderColor)),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                child: Text(
                                  'OR CONTINUE WITH',
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFF94A3B8), // slate-400
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ),
                              Expanded(child: Divider(color: _borderColor)),
                            ],
                          ),
                          const SizedBox(height: 24),

                          // Social Login (Google)
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                backgroundColor: Colors.white,
                                side: BorderSide(color: _borderColor),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                              ),
                              onPressed: () {},
                              icon: const FaIcon(
                                FontAwesomeIcons.google,
                                color: Color(0xFFEA4335),
                                size: 20,
                              ),
                              label: Text(
                                'Sign up with Google',
                                style: GoogleFonts.inter(
                                  color: const Color(0xFF334155), // slate-700
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 40),

                          // Footer Link
                          RichText(
                            text: TextSpan(
                              style: GoogleFonts.inter(color: _textMuted, fontSize: 14),
                              children: [
                                const TextSpan(text: 'New to Salwabila? '),
                                TextSpan(
                                  text: 'Register here',
                                  style: GoogleFonts.inter(
                                    color: _primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const RegisterScreen(),
                                        ),
                                      );
                                    },
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 40),
                        ],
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

  // Helper Widget untuk Email/Phone
  Widget _buildTextField({required String label, required String hintText}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
          child: Text(
            label,
            style: GoogleFonts.inter(
              color: const Color(0xFF334155), // slate-700
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        TextFormField(
          style: GoogleFonts.inter(fontSize: 16),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: GoogleFonts.inter(color: const Color(0xFF94A3B8)), // slate-400
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(16.0),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(color: _primary.withOpacity(0.2)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(color: _primary, width: 2.0),
            ),
          ),
        ),
      ],
    );
  }

  // Helper Widget untuk Password
  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Password',
                style: GoogleFonts.inter(
                  color: const Color(0xFF334155), // slate-700
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: Text(
                  'Forgot Password?',
                  style: GoogleFonts.inter(
                    color: _primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        TextFormField(
          obscureText: _isObscured,
          style: GoogleFonts.inter(fontSize: 16),
          decoration: InputDecoration(
            hintText: 'Enter your password',
            hintStyle: GoogleFonts.inter(color: const Color(0xFF94A3B8)), // slate-400
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(16.0),
            suffixIcon: IconButton(
              icon: Icon(
                _isObscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                color: const Color(0xFF94A3B8),
              ),
              onPressed: () {
                setState(() {
                  _isObscured = !_isObscured;
                });
              },
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(color: _primary.withOpacity(0.2)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(color: _primary, width: 2.0),
            ),
          ),
        ),
      ],
    );
  }
}