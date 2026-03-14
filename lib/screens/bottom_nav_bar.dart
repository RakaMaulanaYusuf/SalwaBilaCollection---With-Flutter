import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'homepage_screen.dart';
import 'shop_screen.dart';
import 'request_screen.dart';
import 'order_screen.dart';
import 'profile_screen.dart';
import 'chat_screen.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;

  const BottomNavBar({super.key, required this.currentIndex});

  static const Color _primary = Color(0xFFEEBD2B);
  static const Color _bgLight = Color(0xFFF8F7F6);
  static const Color _navDark = Color(0xFF2A2620);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> navItems = [
      {
        'icon': Icons.home_rounded,
        'outlineIcon': Icons.home_outlined,
        'label': 'Home',
        'index': 0,
      },
      {
        'icon': Icons.checkroom_rounded,
        'outlineIcon': Icons.checkroom_outlined,
        'label': 'Shop',
        'index': 1,
      },
      {
        'icon': Icons.content_cut_rounded,
        'outlineIcon': Icons.content_cut,
        'label': 'Custom',
        'index': 2,
      },
      {
        'icon': Icons.chat_bubble_rounded,
        'outlineIcon': Icons.chat_bubble_outline,
        'label': 'Chat',
        'index': 3,
      },
      {
        'icon': Icons.receipt_long_rounded,
        'outlineIcon': Icons.receipt_long_outlined,
        'label': 'Order',
        'index': 4,
      },
      {
        'icon': Icons.person_rounded,
        'outlineIcon': Icons.person_outline,
        'label': 'Profile',
        'index': 5,
      },
    ];

    return Container(
      color: _bgLight,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              color: _navDark,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: _navDark.withOpacity(0.4),
                  blurRadius: 24,
                  spreadRadius: -2,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: _primary.withOpacity(0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: navItems.map((item) {
                final bool isSelected = currentIndex == item['index'];
                return _NavItem(
                  icon: item['icon'] as IconData,
                  outlineIcon: item['outlineIcon'] as IconData,
                  label: item['label'] as String,
                  index: item['index'] as int,
                  isSelected: isSelected,
                  currentIndex: currentIndex,
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData outlineIcon;
  final String label;
  final int index;
  final bool isSelected;
  final int currentIndex;

  static const Color _primary = Color(0xFFEEBD2B);
  static const Color _navDark = Color(0xFF2A2620);

  const _NavItem({
    required this.icon,
    required this.outlineIcon,
    required this.label,
    required this.index,
    required this.isSelected,
    required this.currentIndex,
  });

  void _navigate(BuildContext context) {
    if (currentIndex == index) return;
    final route = switch (index) {
      0 => MaterialPageRoute(builder: (_) => const HomeScreen()),
      1 => MaterialPageRoute(builder: (_) => const ShopScreen()),
      2 => MaterialPageRoute(builder: (_) => const RequestScreen()),
      3 => MaterialPageRoute(builder: (_) => const ChatScreen()),
      4 => MaterialPageRoute(builder: (_) => const OrderScreen()),
      5 => MaterialPageRoute(builder: (_) => const ProfileScreen()),
      _ => null,
    };
    if (route != null) {
      Navigator.pushReplacement(context, route);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _navigate(context),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: isSelected
            ? const EdgeInsets.symmetric(horizontal: 14, vertical: 8)
            : const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: isSelected
            ? BoxDecoration(
                color: _primary,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: _primary.withOpacity(0.5),
                    blurRadius: 12,
                    spreadRadius: -2,
                    offset: const Offset(0, 4),
                  ),
                ],
              )
            : const BoxDecoration(),
        child: isSelected
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: _navDark, size: 18),
                  const SizedBox(width: 6),
                  Text(
                    label,
                    style: GoogleFonts.inter(
                      color: _navDark,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              )
            : Icon(outlineIcon, color: Colors.white.withOpacity(0.4), size: 22),
      ),
    );
  }
}
