import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'bottom_nav_bar.dart'; // Pastikan import sesuai dengan nama file kamu

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final Color _primary = const Color(0xFFEEBD2B);
  final Color _bgLight = const Color(0xFFFDFCF9);
  final Color _textDark = const Color(0xFF0F172A);
  final Color _textMuted = const Color(0xFF64748B);
  final Color _softCream = const Color(0xFFF8F4EB);

  final TextEditingController _messageController = TextEditingController();

  // Mockup data chat
  final List<Map<String, dynamic>> _messages = [
    {
      'isMe': false,
      'text':
          'Halo kak Sarah! Ada yang bisa kami bantu terkait koleksi terbaru atau custom order?',
      'time': '10:00 AM',
    },
    {
      'isMe': true,
      'text':
          'Halo, untuk Amara Silk Gown apakah bisa di-custom ukuran lengannya menjadi lebih panjang?',
      'time': '10:05 AM',
    },
    {
      'isMe': false,
      'text':
          'Tentu bisa kak! Untuk custom ukuran lengan dikenakan biaya tambahan Rp 150.000. Apakah kakak tertarik?',
      'time': '10:12 AM',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      // AppBar
      appBar: AppBar(
        backgroundColor: _bgLight.withOpacity(0.9),
        elevation: 0,
        scrolledUnderElevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: _primary.withOpacity(0.1), height: 1.0),
        ),
        title: Column(
          children: [
            Text(
              'Boutique Stylist',
              style: GoogleFonts.newsreader(
                color: _textDark,
                fontSize: 20,
                fontWeight: FontWeight.w600,
                fontStyle: FontStyle.italic,
              ),
            ),
            Text(
              'Online',
              style: GoogleFonts.inter(
                color: _primary,
                fontSize: 10,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),

      // Body
      body: Column(
        children: [
          // List Chat
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final isMe = msg['isMe'];
                return _buildChatBubble(msg['text'], msg['time'], isMe);
              },
            ),
          ),

          // Input Area (Diberi padding bawah agar tidak tertutup BottomNavBar)
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: _primary.withOpacity(0.1))),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  offset: const Offset(0, -4),
                  blurRadius: 12,
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.add_photo_alternate_outlined,
                      color: _textMuted,
                    ),
                    onPressed: () {},
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: _softCream,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: _primary.withOpacity(0.2)),
                      ),
                      child: TextField(
                        controller: _messageController,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: _textDark,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Tulis pesan...',
                          hintStyle: GoogleFonts.inter(
                            color: _textMuted,
                            fontSize: 13,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      if (_messageController.text.isNotEmpty) {
                        setState(() {
                          _messages.add({
                            'isMe': true,
                            'text': _messageController.text,
                            'time': 'Now',
                          });
                          _messageController.clear();
                        });
                      }
                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: _primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: _primary.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // Bottom Nav ditaruh di sini
      extendBody: true,
      bottomNavigationBar: const BottomNavBar(currentIndex: 3),
    );
  }

  Widget _buildChatBubble(String text, String time, bool isMe) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: isMe
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.75,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isMe ? _primary : _softCream,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: Radius.circular(isMe ? 16 : 4),
                bottomRight: Radius.circular(isMe ? 4 : 16),
              ),
              border: isMe
                  ? null
                  : Border.all(color: _primary.withOpacity(0.1)),
            ),
            child: Text(
              text,
              style: GoogleFonts.inter(
                color: isMe ? Colors.white : _textDark,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(time, style: GoogleFonts.inter(color: _textMuted, fontSize: 10)),
        ],
      ),
    );
  }
}
