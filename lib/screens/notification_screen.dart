import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  final Color _primary = const Color(0xFFEEBD2B);
  final Color _bgLight = const Color(0xFFFDFCF9);
  final Color _textDark = const Color(0xFF0F172A);
  final Color _textMuted = const Color(0xFF64748B);
  final Color _softCream = const Color(0xFFF8F4EB);

  @override
  Widget build(BuildContext context) {
    // Mockup data notifikasi
    final List<Map<String, dynamic>> notifications = [
      {
        'title': 'Pesanan Sedang Dikirim',
        'desc': 'Gaun Amara Silk Gown Anda sedang dalam perjalanan oleh kurir.',
        'time': '2 jam lalu',
        'icon': Icons.local_shipping_outlined,
        'isUnread': true,
      },
      {
        'title': 'Update Custom Order',
        'desc':
            'Desain untuk request Zoya Dress telah dikonfirmasi oleh penjahit kami.',
        'time': '5 jam lalu',
        'icon': Icons.content_cut,
        'isUnread': true,
      },
      {
        'title': 'Promo Spesial Weekend!',
        'desc': 'Nikmati potongan 20% untuk koleksi New Arrivals minggu ini.',
        'time': 'Kemarin',
        'icon': Icons.card_giftcard,
        'isUnread': false,
      },
      {
        'title': 'Pesanan Selesai',
        'desc':
            'Terima kasih telah berbelanja! Berikan ulasan untuk pesanan Luna Floral Midi.',
        'time': '3 hari lalu',
        'icon': Icons.check_circle_outline,
        'isUnread': false,
      },
    ];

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
          icon: Icon(Icons.arrow_back_ios_new, color: _textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Notifications',
          style: GoogleFonts.newsreader(
            color: _textDark,
            fontSize: 22,
            fontWeight: FontWeight.w600,
            fontStyle: FontStyle.italic,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) =>
            Divider(color: _primary.withOpacity(0.1), height: 1),
        itemBuilder: (context, index) {
          final notif = notifications[index];
          return Container(
            color: notif['isUnread']
                ? _softCream.withOpacity(0.5)
                : Colors.transparent,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon Wrapper
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: _primary.withOpacity(0.2)),
                  ),
                  child: Icon(notif['icon'], color: _primary, size: 20),
                ),
                const SizedBox(width: 16),

                // Text Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              notif['title'],
                              style: GoogleFonts.inter(
                                color: _textDark,
                                fontSize: 14,
                                fontWeight: notif['isUnread']
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                              ),
                            ),
                          ),
                          if (notif['isUnread'])
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: _primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        notif['desc'],
                        style: GoogleFonts.inter(
                          color: _textMuted,
                          fontSize: 12,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        notif['time'],
                        style: GoogleFonts.inter(
                          color: _textMuted.withOpacity(0.7),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
