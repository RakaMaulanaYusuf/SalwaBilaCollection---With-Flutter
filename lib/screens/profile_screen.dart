import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'homepage_screen.dart';
import 'request_screen.dart';
import 'shop_screen.dart';
import 'order_screen.dart';
import 'chat_screen.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  final Color _primary = const Color(0xFFEEBD2B);
  final Color _bgLight = const Color(0xFFF8F7F6);
  final Color _textDark = const Color(0xFF33312E);
  final Color _textMuted = const Color(0xFF94A3B8);
  final Color _creamDark = const Color(0xFFE5E1D8);

  int _selectedIndex = 5;
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;

  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      extendBody: true,
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: CustomScrollView(
            slivers: [
              _buildSliverAppBar(),
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    _buildStatsRow(),
                    _buildMembershipCard(),
                    _buildDashboardGrid(),
                    _buildRecentActivity(),
                    _buildSettingsSection(),
                    _buildLogoutButton(),
                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ─── SLIVER APP BAR WITH PROFILE HEADER ─────────────────────────────────────

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 320,
      pinned: true,
      backgroundColor: _bgLight,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: const SizedBox.shrink(),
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
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.pin,
        background: _buildProfileHeader(),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(color: _primary.withOpacity(0.12), height: 1),
      ),
      actions: [
        IconButton(
          icon: Stack(
            children: [
              Icon(Icons.notifications_none, color: _textDark, size: 26),
              Positioned(
                top: 2,
                right: 2,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: _bgLight, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(Icons.more_vert, color: _textDark),
          onPressed: () => _showMoreOptions(),
        ),
      ],
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [_primary.withOpacity(0.08), _bgLight],
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 64),
            // Avatar
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: _primary.withOpacity(0.25),
                        blurRadius: 24,
                        spreadRadius: 6,
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 108,
                  height: 108,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                    image: const DecorationImage(
                      image: NetworkImage('https://i.pravatar.cc/300?img=47'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 4,
                  right: 4,
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: _primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: _primary.withOpacity(0.4),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              'Siti Zubaedah',
              style: GoogleFonts.newsreader(
                color: _textDark,
                fontSize: 26,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'siti.zubaedah@gmail.com',
              style: GoogleFonts.inter(color: _textMuted, fontSize: 13),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                color: _primary.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: _primary.withOpacity(0.25)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.workspace_premium, color: _primary, size: 15),
                  const SizedBox(width: 5),
                  Text(
                    'GOLD MEMBER',
                    style: GoogleFonts.inter(
                      color: _primary,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // ─── STATS ROW ───────────────────────────────────────────────────────────────

  Widget _buildStatsRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _creamDark.withOpacity(0.5)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            _buildStatItem('24', 'Orders', Icons.shopping_bag_outlined),
            _buildStatDivider(),
            _buildStatItem('3', 'Custom\nRequests', Icons.auto_fix_high),
            _buildStatDivider(),
            _buildStatItem('1.2K', 'Points', Icons.diamond_outlined),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: _primary, size: 20),
          const SizedBox(height: 6),
          Text(
            value,
            style: GoogleFonts.newsreader(
              color: _textDark,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: _textMuted,
              fontSize: 11,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatDivider() {
    return Container(width: 1, height: 48, color: _creamDark.withOpacity(0.6));
  }

  // ─── MEMBERSHIP CARD ─────────────────────────────────────────────────────────

  Widget _buildMembershipCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [const Color(0xFF33312E), const Color(0xFF4A4540)],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: _textDark.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Salwabila',
                      style: GoogleFonts.newsreader(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 13,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    Text(
                      'Gold Member',
                      style: GoogleFonts.newsreader(
                        color: _primary,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                Icon(Icons.workspace_premium, color: _primary, size: 36),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'POIN SAAT INI',
                      style: GoogleFonts.inter(
                        color: Colors.white.withOpacity(0.4),
                        fontSize: 9,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '1.280 pts',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'MENUJU PLATINUM',
                      style: GoogleFonts.inter(
                        color: Colors.white.withOpacity(0.4),
                        fontSize: 9,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    SizedBox(
                      width: 140,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: 0.64,
                          backgroundColor: Colors.white.withOpacity(0.15),
                          color: _primary,
                          minHeight: 6,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '1.280 / 2.000 pts',
                      style: GoogleFonts.inter(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ─── DASHBOARD GRID ──────────────────────────────────────────────────────────

  Widget _buildDashboardGrid() {
    final List<Map<String, dynamic>> items = [
      {
        'title': 'My Orders',
        'sub': '3 aktif',
        'icon': Icons.shopping_bag_outlined,
        'badge': '3',
      },
      {
        'title': 'Custom Request',
        'sub': '1 diproses',
        'icon': Icons.auto_fix_high,
        'badge': '1',
      },
      {
        'title': 'Wishlist',
        'sub': '7 item',
        'icon': Icons.favorite_border,
        'badge': null,
      },
      {
        'title': 'Voucher',
        'sub': '2 tersedia',
        'icon': Icons.local_offer_outlined,
        'badge': '2',
      },
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 10),
            child: Text(
              'Dashboard',
              style: GoogleFonts.newsreader(
                color: _textDark,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          Row(
            children: [
              Expanded(child: _buildDashCard(items[0])),
              const SizedBox(width: 10),
              Expanded(child: _buildDashCard(items[1])),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: _buildDashCard(items[2])),
              const SizedBox(width: 10),
              Expanded(child: _buildDashCard(items[3])),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDashCard(Map<String, dynamic> item) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _creamDark.withOpacity(0.5)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: _primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(item['icon'], color: _primary, size: 22),
                ),
                if (item['badge'] != null)
                  Positioned(
                    top: -4,
                    right: -4,
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: _primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: Center(
                        child: Text(
                          item['badge'],
                          style: GoogleFonts.inter(
                            color: _textDark,
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item['title'],
                    style: GoogleFonts.inter(
                      color: _textDark,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item['sub'],
                    style: GoogleFonts.inter(color: _textMuted, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── RECENT ACTIVITY ─────────────────────────────────────────────────────────

  Widget _buildRecentActivity() {
    final List<Map<String, dynamic>> activities = [
      {
        'title': 'Silk Gamis Luxe',
        'sub': 'Pesanan dikirim · 2 hari lalu',
        'icon': Icons.local_shipping_outlined,
        'color': Colors.blue,
        'image': 'https://i.pravatar.cc/60?img=1',
      },
      {
        'title': 'Custom Kaftan Request',
        'sub': 'Sedang diproses · 4 hari lalu',
        'icon': Icons.auto_fix_high,
        'color': Colors.orange,
        'image': 'https://i.pravatar.cc/60?img=2',
      },
      {
        'title': 'Poin didapat +120',
        'sub': 'Dari pembelian · 1 minggu lalu',
        'icon': Icons.diamond_outlined,
        'color': Color(0xFFEEBD2B),
        'image': null,
      },
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Aktivitas Terkini',
                  style: GoogleFonts.newsreader(
                    color: _textDark,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    'Lihat semua',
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
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _creamDark.withOpacity(0.5)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: activities.asMap().entries.map((e) {
                final isLast = e.key == activities.length - 1;
                return Column(
                  children: [
                    _buildActivityTile(e.value),
                    if (!isLast)
                      Divider(
                        height: 1,
                        color: _creamDark.withOpacity(0.4),
                        indent: 60,
                      ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityTile(Map<String, dynamic> item) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: (item['color'] as Color).withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          item['icon'] as IconData,
          color: item['color'] as Color,
          size: 20,
        ),
      ),
      title: Text(
        item['title'],
        style: GoogleFonts.inter(
          color: _textDark,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        item['sub'],
        style: GoogleFonts.inter(color: _textMuted, fontSize: 11),
      ),
      trailing: Icon(Icons.chevron_right, color: _creamDark, size: 20),
      onTap: () {},
    );
  }

  // ─── SETTINGS SECTION ────────────────────────────────────────────────────────

  Widget _buildSettingsSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 12),
            child: Text(
              'Pengaturan',
              style: GoogleFonts.newsreader(
                color: _textDark,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _creamDark.withOpacity(0.5)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                _buildSettingsTile(
                  'Informasi Pribadi',
                  Icons.person_outline,
                  subtitle: 'Nama, nomor HP, alamat',
                ),
                _buildDivider(),
                _buildSettingsTile(
                  'Metode Pembayaran',
                  Icons.credit_card_outlined,
                  subtitle: 'Kartu, transfer, e-wallet',
                ),
                _buildDivider(),
                _buildSettingsTile(
                  'Alamat Pengiriman',
                  Icons.location_on_outlined,
                  subtitle: '2 alamat tersimpan',
                ),
                _buildDivider(),
                _buildSettingsTile(
                  'Keamanan & Privasi',
                  Icons.security_outlined,
                  subtitle: 'Password, PIN, 2FA',
                ),
                _buildDivider(),
                _buildToggleTile(
                  'Notifikasi',
                  Icons.notifications_outlined,
                  _notificationsEnabled,
                  (val) => setState(() => _notificationsEnabled = val),
                ),
                _buildDivider(),
                _buildToggleTile(
                  'Dark Mode',
                  Icons.dark_mode_outlined,
                  _darkModeEnabled,
                  (val) => setState(() => _darkModeEnabled = val),
                ),
                _buildDivider(),
                _buildSettingsTile(
                  'Pusat Bantuan',
                  Icons.headset_mic_outlined,
                  subtitle: 'FAQ, chat CS',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(String title, IconData icon, {String? subtitle}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: _creamDark.withOpacity(0.4),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: _textDark, size: 18),
      ),
      title: Text(
        title,
        style: GoogleFonts.inter(
          color: _textDark,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: GoogleFonts.inter(color: _textMuted, fontSize: 11),
            )
          : null,
      trailing: Icon(Icons.chevron_right, color: _creamDark, size: 20),
      onTap: () {},
    );
  }

  Widget _buildToggleTile(
    String title,
    IconData icon,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: _creamDark.withOpacity(0.4),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: _textDark, size: 18),
      ),
      title: Text(
        title,
        style: GoogleFonts.inter(
          color: _textDark,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: Transform.scale(
        scale: 0.8,
        child: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: _primary,
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(height: 1, color: _creamDark.withOpacity(0.4), indent: 60);
  }

  // ─── LOGOUT BUTTON ───────────────────────────────────────────────────────────

  Widget _buildLogoutButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: GestureDetector(
        onTap: () => _showLogoutDialog(),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.red.withOpacity(0.2)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout, color: Colors.red.shade400, size: 18),
              const SizedBox(width: 8),
              Text(
                'Keluar',
                style: GoogleFonts.inter(
                  color: Colors.red.shade400,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── BOTTOM NAV ──────────────────────────────────────────────────────────────

  Widget _buildBottomNav() {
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
              color: const Color(0xFF2A2620),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF2A2620).withOpacity(0.4),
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
                final bool isSelected = _selectedIndex == item['index'];
                return _buildNavItem(
                  icon: item['icon'] as IconData,
                  outlineIcon: item['outlineIcon'] as IconData,
                  label: item['label'] as String,
                  index: item['index'] as int,
                  isSelected: isSelected,
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required IconData outlineIcon,
    required String label,
    required int index,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        if (_selectedIndex == index) return;
        setState(() => _selectedIndex = index);
        if (index == 0) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomeScreen()),
          );
        } else if (index == 1) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const ShopScreen()),
          );
        } else if (index == 2) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const RequestScreen()),
          );
        } else if (index == 3) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const ChatScreen()),
          );
        } else if (index == 4) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const OrderScreen()),
          );
        }
      },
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
                  Icon(icon, color: const Color(0xFF2A2620), size: 18),
                  const SizedBox(width: 6),
                  Text(
                    label,
                    style: GoogleFonts.inter(
                      color: const Color(0xFF2A2620),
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

  // ─── DIALOGS & BOTTOM SHEETS ─────────────────────────────────────────────────

  void _showLogoutDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => Container(
        decoration: BoxDecoration(
          color: _bgLight,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border.all(color: _primary.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              width: 48,
              height: 4,
              margin: const EdgeInsets.only(top: 12, bottom: 8),
              decoration: BoxDecoration(
                color: _creamDark,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Column(
                children: [
                  // Icon lingkaran
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _primary.withOpacity(0.5),
                        width: 2,
                      ),
                    ),
                    child: Icon(Icons.logout, color: _primary, size: 28),
                  ),
                  const SizedBox(height: 16),
                  // Brand label
                  Text(
                    'SALWABILA COLLECTION',
                    style: GoogleFonts.newsreader(
                      color: _primary,
                      fontSize: 11,
                      letterSpacing: 2,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Title
                  Text(
                    'Yakin ingin keluar?',
                    style: GoogleFonts.newsreader(
                      color: _textDark,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Kami akan merindukan kehadiran Anda. Keranjang belanja Anda akan tetap tersimpan untuk kunjungan berikutnya.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: _textMuted,
                      fontSize: 13,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Tombol Keluar
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primary,
                        foregroundColor: _textDark,
                        elevation: 0,
                        shadowColor: _primary.withOpacity(0.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const LoginScreen(), // Pastikan nama class di file login_screen.dart adalah LoginScreen
                          ),
                          (route) => false, // false berarti hapus semua stack
                        );
                      },
                      icon: const Icon(Icons.logout, size: 18),
                      label: Text(
                        'Keluar',
                        style: GoogleFonts.inter(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Tombol Batal
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: TextButton(
                      style: TextButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        'Batal',
                        style: GoogleFonts.inter(
                          color: _textMuted,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Footer strip
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: _creamDark.withOpacity(0.3),
                border: Border(
                  top: BorderSide(color: _creamDark.withOpacity(0.5)),
                ),
              ),
              child: Text(
                'PREMIUM BOUTIQUE EXPERIENCE',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: _textMuted,
                  fontSize: 9,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMoreOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: _creamDark,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              _buildSheetItem(Icons.share_outlined, 'Bagikan Profil'),
              _buildSheetItem(Icons.qr_code_outlined, 'QR Code Saya'),
              _buildSheetItem(Icons.help_outline, 'Syarat & Ketentuan'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSheetItem(IconData icon, String label) {
    return ListTile(
      leading: Icon(icon, color: _textDark),
      title: Text(
        label,
        style: GoogleFonts.inter(color: _textDark, fontWeight: FontWeight.w500),
      ),
      onTap: () => Navigator.pop(context),
    );
  }
}
