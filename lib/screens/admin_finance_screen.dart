import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'admin_components.dart';

class AdminFinanceScreen extends StatefulWidget {
  const AdminFinanceScreen({super.key});
  @override
  State<AdminFinanceScreen> createState() => _AdminFinanceScreenState();
}

class _AdminFinanceScreenState extends State<AdminFinanceScreen> {
  int _selectedPeriod = 1;
  final _periods = ['Minggu Ini', 'Bulan Ini', 'Tahun Ini'];

  final _monthly = [
    {'month': 'Jan', 'revenue': 38.4, 'orders': 210},
    {'month': 'Feb', 'revenue': 42.1, 'orders': 248},
    {'month': 'Mar', 'revenue': 39.6, 'orders': 224},
    {'month': 'Apr', 'revenue': 46.8, 'orders': 292},
    {'month': 'Mei', 'revenue': 44.2, 'orders': 270},
    {'month': 'Jun', 'revenue': 48.2, 'orders': 324},
  ];

  final _transactions = [
    {
      'id': '#SC-8821',
      'name': 'Siti Rahma',
      'type': 'Penjualan',
      'amount': 1800000,
      'date': '12 Jun',
      'plus': true,
    },
    {
      'id': '#SC-8820',
      'name': 'Dewi Ayu',
      'type': 'Penjualan',
      'amount': 4500000,
      'date': '11 Jun',
      'plus': true,
    },
    {
      'id': 'REFUND-12',
      'name': 'Laila Nadia',
      'type': 'Refund',
      'amount': 2625000,
      'date': '10 Jun',
      'plus': false,
    },
    {
      'id': '#SC-8819',
      'name': 'Nur Fatimah',
      'type': 'Penjualan',
      'amount': 1275000,
      'date': '10 Jun',
      'plus': true,
    },
    {
      'id': '#SC-8818',
      'name': 'Aisyah M.',
      'type': 'Penjualan',
      'amount': 1650000,
      'date': '9 Jun',
      'plus': true,
    },
    {
      'id': 'REFUND-11',
      'name': 'Budi Santoso',
      'type': 'Refund',
      'amount': 950000,
      'date': '8 Jun',
      'plus': false,
    },
  ];

  String _formatCurrency(double value) {
    if (value >= 1000000) return 'Rp ${(value / 1000000).toStringAsFixed(1)}Jt';
    if (value >= 1000) return 'Rp ${(value / 1000).toStringAsFixed(0)}K';
    return 'Rp ${value.toStringAsFixed(0)}';
  }

  double get _maxRevenue => _monthly
      .map((m) => m['revenue'] as double)
      .reduce((a, b) => a > b ? a : b);

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      currentIndex: 6,
      title: 'Keuangan',
      actions: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AdminColors.primaryDim,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.download_outlined,
              color: AdminColors.primary,
              size: 18,
            ),
          ),
          onPressed: () => _showExportOptions(context),
        ),
      ],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPeriodSelector(),
            const SizedBox(height: 12),
            _buildKPICards(),
            const SizedBox(height: 16),
            _buildBarChart(),
            const SizedBox(height: 16),
            _buildCategoryBreakdown(),
            const SizedBox(height: 16),
            _buildTransactionList(),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodSelector() {
    return Row(
      children: List.generate(_periods.length, (i) {
        final sel = _selectedPeriod == i;
        return Padding(
          padding: EdgeInsets.only(right: i < _periods.length - 1 ? 8 : 0),
          child: GestureDetector(
            onTap: () => setState(() => _selectedPeriod = i),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: sel ? AdminColors.primary : AdminColors.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: sel ? AdminColors.primary : AdminColors.border,
                ),
              ),
              child: Text(
                _periods[i],
                style: GoogleFonts.inter(
                  color: sel
                      ? const Color(0xFF1A1814)
                      : AdminColors.textSecondary,
                  fontSize: 12,
                  fontWeight: sel ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildKPICards() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: AdminStatCard(
                title: 'Pendapatan',
                value: 'Rp 48.2Jt',
                icon: Icons.trending_up_rounded,
                color: AdminColors.success,
                trend: '+12%',
                trendUp: true,
                subtitle: 'bulan ini',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: AdminStatCard(
                title: 'Total Tahun',
                value: 'Rp 312Jt',
                icon: Icons.bar_chart_rounded,
                color: AdminColors.primary,
                trend: '+28%',
                trendUp: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: AdminStatCard(
                title: 'Menunggu Bayar',
                value: 'Rp 4.8Jt',
                icon: Icons.schedule_outlined,
                color: AdminColors.warning,
                subtitle: '3 transaksi',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: AdminStatCard(
                title: 'Total Refund',
                value: 'Rp 3.6Jt',
                icon: Icons.replay_outlined,
                color: AdminColors.danger,
                subtitle: 'bulan ini',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBarChart() {
    return AdminCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AdminSectionHeader(title: 'Grafik Pendapatan 2026'),
          const SizedBox(height: 16),
          SizedBox(
            height: 140,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: _monthly.map((m) {
                final pct = (m['revenue'] as double) / _maxRevenue;
                final isLatest = m['month'] == 'Jun';
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: GestureDetector(
                      onTap: () => _showMonthDetail(m),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (isLatest)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AdminColors.primaryDim,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  _formatCurrency(m['revenue'] as double),
                                  style: GoogleFonts.inter(
                                    color: AdminColors.primary,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 500),
                            height: 100 * pct,
                            decoration: BoxDecoration(
                              color: isLatest
                                  ? AdminColors.primary
                                  : AdminColors.primary.withOpacity(0.28),
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(6),
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            m['month'] as String,
                            style: GoogleFonts.inter(
                              color: AdminColors.textMuted,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBreakdown() {
    final categories = [
      {'cat': 'Gamis', 'pct': 0.38, 'amount': 'Rp 18.3Jt'},
      {'cat': 'Kaftan', 'pct': 0.28, 'amount': 'Rp 13.5Jt'},
      {'cat': 'Custom', 'pct': 0.20, 'amount': 'Rp 9.6Jt'},
      {'cat': 'Abaya', 'pct': 0.14, 'amount': 'Rp 6.8Jt'},
    ];
    final colors = [
      AdminColors.primary,
      AdminColors.info,
      AdminColors.success,
      AdminColors.warning,
    ];

    return AdminCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AdminSectionHeader(title: 'Pendapatan per Kategori'),
          const SizedBox(height: 14),
          ...List.generate(categories.length, (i) {
            final c = categories[i];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: colors[i],
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 52,
                    child: Text(
                      c['cat'] as String,
                      style: GoogleFonts.inter(
                        color: AdminColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: c['pct'] as double,
                        backgroundColor: AdminColors.border,
                        color: colors[i],
                        minHeight: 8,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    c['amount'] as String,
                    style: GoogleFonts.inter(
                      color: AdminColors.textPrimary,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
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

  Widget _buildTransactionList() {
    return AdminCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AdminSectionHeader(
            title: 'Riwayat Transaksi',
            action: 'Export Excel',
          ),
          const SizedBox(height: 12),
          ..._transactions.map((t) {
            final isPlus = t['plus'] as bool;
            final amount = t['amount'] as int;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: (isPlus ? AdminColors.success : AdminColors.danger)
                          .withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      isPlus
                          ? Icons.arrow_downward_rounded
                          : Icons.arrow_upward_rounded,
                      color: isPlus ? AdminColors.success : AdminColors.danger,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t['name'] as String,
                          style: GoogleFonts.inter(
                            color: AdminColors.textPrimary,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          '${t['type']} · ${t['id']}',
                          style: GoogleFonts.inter(
                            color: AdminColors.textMuted,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${isPlus ? '+' : '-'}Rp ${_formatRaw(amount)}',
                        style: GoogleFonts.inter(
                          color: isPlus
                              ? AdminColors.success
                              : AdminColors.danger,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        t['date'] as String,
                        style: GoogleFonts.inter(
                          color: AdminColors.textMuted,
                          fontSize: 10,
                        ),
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

  String _formatRaw(int amount) {
    final s = amount.toString();
    final result = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) result.write('.');
      result.write(s[i]);
    }
    return result.toString();
  }

  void _showMonthDetail(Map<String, dynamic> m) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AdminColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AdminColors.border),
        ),
        title: Text(
          '${m['month']} 2026',
          style: GoogleFonts.newsreader(
            color: AdminColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _detailRow('Pendapatan', _formatCurrency(m['revenue'] as double)),
            _detailRow('Total Order', '${m['orders']} pesanan'),
            _detailRow(
              'Rata-rata/Order',
              _formatCurrency(
                (m['revenue'] as double) * 1000000 / (m['orders'] as int),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Tutup',
              style: GoogleFonts.inter(color: AdminColors.primary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              color: AdminColors.textSecondary,
              fontSize: 13,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.inter(
              color: AdminColors.primary,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  void _showExportOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AdminColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: AdminColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              ListTile(
                leading: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AdminColors.danger.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.picture_as_pdf,
                    color: AdminColors.danger,
                    size: 16,
                  ),
                ),
                title: Text(
                  'Export PDF',
                  style: GoogleFonts.inter(
                    color: AdminColors.textPrimary,
                    fontSize: 13,
                  ),
                ),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AdminColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.table_chart_outlined,
                    color: AdminColors.success,
                    size: 16,
                  ),
                ),
                title: Text(
                  'Export Excel',
                  style: GoogleFonts.inter(
                    color: AdminColors.textPrimary,
                    fontSize: 13,
                  ),
                ),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
