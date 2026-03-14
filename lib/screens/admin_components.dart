import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_screen.dart';
import 'admin_dashboard_screen.dart';
import 'admin_products_screen.dart';
import 'admin_orders_screen.dart';
import 'admin_custom_screen.dart';
import 'admin_customers_screen.dart';
import 'admin_promo_screen.dart';
import 'admin_finance_screen.dart';
import 'admin_chat_screen.dart';

// ─── Admin Color Palette ─────────────────────────────────────────────────────
class AdminColors {
  static const bg = Color(0xFF0F0E0B);
  static const surface = Color(0xFF1A1814);
  static const card = Color(0xFF221F18);
  static const border = Color(0xFF2E2A22);
  static const primary = Color(0xFFEEBD2B);
  static const primaryDim = Color(0x33EEBD2B);
  static const textPrimary = Color(0xFFF0EDE6);
  static const textSecondary = Color(0xFF8A8070);
  static const textMuted = Color(0xFF4A4540);
  static const success = Color(0xFF4CAF7D);
  static const warning = Color(0xFFE8A838);
  static const danger = Color(0xFFE85454);
  static const info = Color(0xFF5B9BD5);
}

// ─── Admin Nav Items ──────────────────────────────────────────────────────────
class AdminNavItem {
  final String label;
  final IconData icon;
  final int index;
  const AdminNavItem(this.label, this.icon, this.index);
}

const adminNavItems = [
  AdminNavItem('Dashboard', Icons.grid_view_rounded, 0),
  AdminNavItem('Produk', Icons.inventory_2_outlined, 1),
  AdminNavItem('Order', Icons.receipt_long_outlined, 2),
  AdminNavItem('Custom', Icons.auto_fix_high, 3),
  AdminNavItem('Customer', Icons.people_outline, 4),
  AdminNavItem('Promo', Icons.local_offer_outlined, 5),
  AdminNavItem('Keuangan', Icons.bar_chart_rounded, 6),
  AdminNavItem('Chat', Icons.chat_bubble_outline, 7),
];

// ─── Admin Scaffold ───────────────────────────────────────────────────────────
class AdminScaffold extends StatefulWidget {
  final int currentIndex;
  final String title;
  final Widget body;
  final Widget? fab;
  final List<Widget>? actions;

  const AdminScaffold({
    super.key,
    required this.currentIndex,
    required this.title,
    required this.body,
    this.fab,
    this.actions,
  });

  @override
  State<AdminScaffold> createState() => _AdminScaffoldState();
}

class _AdminScaffoldState extends State<AdminScaffold> {
  int get currentIndex => widget.currentIndex;
  String get title => widget.title;
  Widget get body => widget.body;
  Widget? get fab => widget.fab;
  List<Widget>? get actions => widget.actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AdminColors.bg,
      appBar: _buildAppBar(context),
      drawer: _buildDrawer(context),
      body: body,
      floatingActionButton: fab,
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AdminColors.surface,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: Builder(
        builder: (ctx) => IconButton(
          icon: const Icon(Icons.menu_rounded, color: AdminColors.textPrimary),
          onPressed: () => Scaffold.of(ctx).openDrawer(),
        ),
      ),
      title: Row(
        children: [
          RichText(
            text: TextSpan(
              style: GoogleFonts.newsreader(
                color: AdminColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                fontStyle: FontStyle.italic,
              ),
              children: [
                const TextSpan(text: 'Salwabila '),
                const TextSpan(
                  text: 'Admin',
                  style: TextStyle(color: AdminColors.primary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AdminColors.primaryDim,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AdminColors.primary.withOpacity(0.3)),
            ),
            child: Text(
              title,
              style: GoogleFonts.inter(
                color: AdminColors.primary,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
      actions: [
        if (actions != null) ...actions!,
        Stack(
          children: [
            IconButton(
              icon: const Icon(
                Icons.notifications_outlined,
                color: AdminColors.textSecondary,
              ),
              onPressed: () {},
            ),
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: AdminColors.danger,
                  shape: BoxShape.circle,
                  border: Border.all(color: AdminColors.surface, width: 1.5),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: CircleAvatar(
            radius: 16,
            backgroundColor: AdminColors.primaryDim,
            child: Text(
              'A',
              style: GoogleFonts.inter(
                color: AdminColors.primary,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ],
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(height: 1, thickness: 1, color: AdminColors.border),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: AdminColors.surface,
      width: 240,
      child: Column(
        children: [
          // ─── Header ──────────────────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 56, 20, 20),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AdminColors.border)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AdminColors.primaryDim,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AdminColors.primary.withOpacity(0.4),
                    ),
                  ),
                  child: const Icon(
                    Icons.admin_panel_settings_outlined,
                    color: AdminColors.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Admin Panel',
                  style: GoogleFonts.newsreader(
                    color: AdminColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                Text(
                  'admin@salwabila.com',
                  style: GoogleFonts.inter(
                    color: AdminColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          // ─── Nav Items ────────────────────────────────────────────────────
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: adminNavItems.map((item) {
                final isSelected = item.index == currentIndex;

                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AdminColors.primaryDim
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: isSelected
                        ? Border.all(
                            color: AdminColors.primary.withOpacity(0.2),
                          )
                        : null,
                  ),
                  child: ListTile(
                    dense: true,
                    leading: Icon(
                      item.icon,
                      color: isSelected
                          ? AdminColors.primary
                          : AdminColors.textSecondary,
                      size: 20,
                    ),
                    title: Text(
                      item.label,
                      style: GoogleFonts.inter(
                        color: isSelected
                            ? AdminColors.primary
                            : AdminColors.textSecondary,
                        fontSize: 13,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                    trailing: isSelected
                        ? Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: AdminColors.primary,
                              shape: BoxShape.circle,
                            ),
                          )
                        : null,
                    onTap: () {
                      Navigator.of(context).pop();

                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (!mounted) return;
                        _navigateTo(this.context, item.index);
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          // ─── Tombol Keluar ────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AdminColors.border)),
            ),
            child: ListTile(
              dense: true,
              leading: const Icon(
                Icons.logout_rounded,
                color: AdminColors.danger,
                size: 20,
              ),
              title: Text(
                'Keluar',
                style: GoogleFonts.inter(
                  color: AdminColors.danger,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  this.context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ─── Navigasi antar halaman admin ─────────────────────────────────────────
  void _navigateTo(BuildContext context, int index) {
    if (index == currentIndex) return;

    late final Widget destination;

    switch (index) {
      case 0:
        destination = const AdminDashboardScreen();
      case 1:
        destination = const AdminProductsScreen();
      case 2:
        destination = const AdminOrdersScreen();
      case 3:
        destination = const AdminCustomScreen();
      case 4:
        destination = const AdminCustomersScreen();
      case 5:
        destination = const AdminPromoScreen();
      case 6:
        destination = const AdminFinanceScreen();
      case 7:
        destination = const AdminChatScreen();
      default:
        return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => destination),
    );
  }
}

// ─── Shared Widgets ───────────────────────────────────────────────────────────

class AdminCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final Color? color;

  const AdminCard({super.key, required this.child, this.padding, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color ?? AdminColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AdminColors.border),
      ),
      child: child,
    );
  }
}

class AdminStatCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final IconData icon;
  final Color color;
  final String? trend;
  final bool trendUp;

  const AdminStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.subtitle,
    this.trend,
    this.trendUp = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AdminColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AdminColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              if (trend != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: (trendUp ? AdminColors.success : AdminColors.danger)
                        .withOpacity(0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        trendUp
                            ? Icons.trending_up_rounded
                            : Icons.trending_down_rounded,
                        color: trendUp
                            ? AdminColors.success
                            : AdminColors.danger,
                        size: 12,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        trend!,
                        style: GoogleFonts.inter(
                          color: trendUp
                              ? AdminColors.success
                              : AdminColors.danger,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: GoogleFonts.newsreader(
              color: AdminColors.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: GoogleFonts.inter(
              color: AdminColors.textSecondary,
              fontSize: 12,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              style: GoogleFonts.inter(
                color: AdminColors.textMuted,
                fontSize: 11,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class AdminStatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const AdminStatusBadge({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class AdminSectionHeader extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;

  const AdminSectionHeader({
    super.key,
    required this.title,
    this.action,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.newsreader(
            color: AdminColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.italic,
          ),
        ),
        if (action != null)
          GestureDetector(
            onTap: onAction,
            child: Text(
              action!,
              style: GoogleFonts.inter(
                color: AdminColors.primary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}
