import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'admin_components.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      currentIndex: 0,
      title: 'Dashboard',
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 700;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildGreeting(isMobile),
                const SizedBox(height: 20),
                _buildStatGrid(isMobile),
                const SizedBox(height: 24),
                _buildRevenueCard(),
                const SizedBox(height: 24),
                isMobile
                    ? Column(
                        children: [
                          _buildRecentOrders(),
                          const SizedBox(height: 12),
                          _buildTopProducts(),
                        ],
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: _buildRecentOrders()),
                          const SizedBox(width: 12),
                          Expanded(child: _buildTopProducts()),
                        ],
                      ),
                const SizedBox(height: 24),
                _buildQuickActions(isMobile),
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildGreeting(bool isMobile) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: isMobile ? double.infinity : 320,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Selamat datang kembali 👋',
                style: GoogleFonts.inter(
                  color: AdminColors.textSecondary,
                  fontSize: 13,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                'Admin Salwabila',
                style: GoogleFonts.newsreader(
                  color: AdminColors.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  fontStyle: FontStyle.italic,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AdminColors.card,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AdminColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.calendar_today_outlined,
                color: AdminColors.textSecondary,
                size: 14,
              ),
              const SizedBox(width: 6),
              Text(
                'Juni 2026',
                style: GoogleFonts.inter(
                  color: AdminColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatGrid(bool isMobile) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: isMobile ? 1.18 : 1.4,
      children: const [
        AdminStatCard(
          title: 'Total Pendapatan',
          value: 'Rp 48.2Jt',
          icon: Icons.payments_outlined,
          color: AdminColors.primary,
          trend: '+12%',
          trendUp: true,
          subtitle: 'bulan ini',
        ),
        AdminStatCard(
          title: 'Total Order',
          value: '324',
          icon: Icons.shopping_bag_outlined,
          color: AdminColors.info,
          trend: '+8%',
          trendUp: true,
          subtitle: '28 menunggu',
        ),
        AdminStatCard(
          title: 'Custom Request',
          value: '17',
          icon: Icons.auto_fix_high,
          color: AdminColors.warning,
          trend: '5 baru',
          trendUp: true,
          subtitle: 'perlu review',
        ),
        AdminStatCard(
          title: 'Total Customer',
          value: '1.204',
          icon: Icons.people_outline,
          color: AdminColors.success,
          trend: '+24',
          trendUp: true,
          subtitle: 'member aktif',
        ),
      ],
    );
  }

  Widget _buildRevenueCard() {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun'];
    final values = [0.4, 0.6, 0.5, 0.75, 0.65, 0.9];

    return AdminCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AdminSectionHeader(
            title: 'Grafik Pendapatan',
            action: 'Detail',
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 140,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(months.length, (i) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        AnimatedContainer(
                          duration: Duration(milliseconds: 400 + i * 80),
                          height: 90 * values[i],
                          decoration: BoxDecoration(
                            color: i == months.length - 1
                                ? AdminColors.primary
                                : AdminColors.primary.withOpacity(0.25),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          months[i],
                          style: GoogleFonts.inter(
                            color: AdminColors.textMuted,
                            fontSize: 10,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentOrders() {
    final orders = [
      {
        'id': '#8821',
        'name': 'Siti Rahma',
        'amount': 'Rp 1.8Jt',
        'status': 'Diproses',
      },
      {
        'id': '#8820',
        'name': 'Dewi Ayu',
        'amount': 'Rp 2.4Jt',
        'status': 'Dikirim',
      },
      {
        'id': '#8819',
        'name': 'Nur Fatimah',
        'amount': 'Rp 950K',
        'status': 'Selesai',
      },
      {
        'id': '#8818',
        'name': 'Aisyah M.',
        'amount': 'Rp 1.2Jt',
        'status': 'Selesai',
      },
    ];

    Color statusColor(String s) {
      if (s == 'Diproses') return AdminColors.warning;
      if (s == 'Dikirim') return AdminColors.info;
      return AdminColors.success;
    }

    return AdminCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AdminSectionHeader(
            title: 'Order Terbaru',
            action: 'Lihat semua',
          ),
          const SizedBox(height: 12),
          ...orders.asMap().entries.map((entry) {
            final index = entry.key;
            final o = entry.value;

            return Padding(
              padding: EdgeInsets.only(
                bottom: index == orders.length - 1 ? 0 : 10,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          o['name']!,
                          style: GoogleFonts.inter(
                            color: AdminColors.textPrimary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          o['id']!,
                          style: GoogleFonts.inter(
                            color: AdminColors.textMuted,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        o['amount']!,
                        style: GoogleFonts.inter(
                          color: AdminColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      AdminStatusBadge(
                        label: o['status']!,
                        color: statusColor(o['status']!),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTopProducts() {
    final products = [
      {'name': 'Silk Gamis Luxe', 'sold': '48 terjual', 'pct': 0.85},
      {'name': 'Midnight Kaftan', 'sold': '36 terjual', 'pct': 0.65},
      {'name': 'Pastel Floral', 'sold': '29 terjual', 'pct': 0.52},
      {'name': 'Sovereign Abaya', 'sold': '22 terjual', 'pct': 0.40},
    ];

    return AdminCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AdminSectionHeader(
            title: 'Produk Terlaris',
            action: 'Lihat semua',
          ),
          const SizedBox(height: 12),
          ...products.asMap().entries.map((entry) {
            final index = entry.key;
            final p = entry.value;

            return Padding(
              padding: EdgeInsets.only(
                bottom: index == products.length - 1 ? 0 : 12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          p['name'] as String,
                          style: GoogleFonts.inter(
                            color: AdminColors.textPrimary,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          p['sold'] as String,
                          textAlign: TextAlign.right,
                          style: GoogleFonts.inter(
                            color: AdminColors.textMuted,
                            fontSize: 10,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: p['pct'] as double,
                      backgroundColor: AdminColors.border,
                      color: AdminColors.primary,
                      minHeight: 5,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildQuickActions(bool isMobile) {
    final actions = [
      {
        'label': 'Tambah Produk',
        'icon': Icons.add_box_outlined,
        'color': AdminColors.primary,
      },
      {
        'label': 'Buat Promo',
        'icon': Icons.local_offer_outlined,
        'color': AdminColors.success,
      },
      {
        'label': 'Laporan',
        'icon': Icons.bar_chart_rounded,
        'color': AdminColors.info,
      },
      {
        'label': 'Broadcast',
        'icon': Icons.campaign_outlined,
        'color': AdminColors.warning,
      },
    ];

    final itemWidth = isMobile ? 150.0 : 170.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AdminSectionHeader(title: 'Aksi Cepat'),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: actions.map((a) {
            final color = a['color'] as Color;

            return SizedBox(
              width: itemWidth,
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AdminColors.card,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AdminColors.border),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          a['icon'] as IconData,
                          color: color,
                          size: 18,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        a['label'] as String,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          color: AdminColors.textSecondary,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
