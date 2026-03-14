import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'admin_components.dart';

class AdminCustomersScreen extends StatefulWidget {
  const AdminCustomersScreen({super.key});
  @override
  State<AdminCustomersScreen> createState() => _AdminCustomersScreenState();
}

class _AdminCustomersScreenState extends State<AdminCustomersScreen> {
  int _selectedFilter = 0;
  final _filters = [
    'Semua',
    'Platinum',
    'Gold',
    'Silver',
    'Bronze',
    'Diblokir',
  ];

  final _customers = [
    {
      'name': 'Dewi Ayu',
      'email': 'dewi.ayu@email.com',
      'phone': '0812-3456-7890',
      'level': 'Platinum',
      'orders': 48,
      'total': 'Rp 86.2Jt',
      'points': 4320,
      'joined': 'Mar 2024',
      'status': 'Aktif',
      'lastOrder': '11 Jun 2026',
    },
    {
      'name': 'Siti Rahma',
      'email': 'siti.rahma@email.com',
      'phone': '0813-2345-6789',
      'level': 'Gold',
      'orders': 24,
      'total': 'Rp 38.4Jt',
      'points': 1920,
      'joined': 'Jan 2025',
      'status': 'Aktif',
      'lastOrder': '12 Jun 2026',
    },
    {
      'name': 'Aisyah M.',
      'email': 'aisyah.m@email.com',
      'phone': '0814-3456-7891',
      'level': 'Gold',
      'orders': 18,
      'total': 'Rp 29.7Jt',
      'points': 1480,
      'joined': 'Jun 2025',
      'status': 'Aktif',
      'lastOrder': '9 Jun 2026',
    },
    {
      'name': 'Nur Fatimah',
      'email': 'nur.fatimah@email.com',
      'phone': '0815-4567-8901',
      'level': 'Silver',
      'orders': 8,
      'total': 'Rp 12.1Jt',
      'points': 480,
      'joined': 'Feb 2026',
      'status': 'Aktif',
      'lastOrder': '10 Jun 2026',
    },
    {
      'name': 'Laila Nadia',
      'email': 'laila.nadia@email.com',
      'phone': '0816-5678-9012',
      'level': 'Bronze',
      'orders': 2,
      'total': 'Rp 3.9Jt',
      'points': 120,
      'joined': 'Mei 2026',
      'status': 'Diblokir',
      'lastOrder': '2 Jun 2026',
    },
  ];

  List<Map<String, dynamic>> get _filtered {
    if (_selectedFilter == 0) return _customers;
    if (_selectedFilter == 5)
      return _customers.where((c) => c['status'] == 'Diblokir').toList();
    return _customers
        .where((c) => c['level'] == _filters[_selectedFilter])
        .toList();
  }

  Color _levelColor(String l) {
    if (l == 'Platinum') return const Color(0xFF9BE0E0);
    if (l == 'Gold') return AdminColors.primary;
    if (l == 'Silver') return const Color(0xFFB0B8C8);
    return const Color(0xFFCD9B6A);
  }

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      currentIndex: 4,
      title: 'Customer',
      body: Column(
        children: [
          _buildTopStats(),
          _buildSearchBar(),
          _buildFilterChips(),
          Expanded(child: _buildCustomerList()),
        ],
      ),
    );
  }

  Widget _buildTopStats() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      child: Row(
        children: [
          _stat('1.204', 'Total', AdminColors.primary),
          const SizedBox(width: 8),
          _stat('1.190', 'Aktif', AdminColors.success),
          const SizedBox(width: 8),
          _stat('340', 'Gold+', AdminColors.warning),
          const SizedBox(width: 8),
          _stat('+24', 'Baru', AdminColors.info),
        ],
      ),
    );
  }

  Widget _stat(String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: GoogleFonts.inter(
                color: color,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.inter(
                color: AdminColors.textMuted,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: AdminColors.card,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AdminColors.border),
        ),
        child: TextField(
          style: GoogleFonts.inter(
            color: AdminColors.textPrimary,
            fontSize: 13,
          ),
          decoration: InputDecoration(
            hintText: 'Cari nama, email, nomor HP...',
            hintStyle: GoogleFonts.inter(
              color: AdminColors.textMuted,
              fontSize: 13,
            ),
            prefixIcon: Icon(
              Icons.search,
              color: AdminColors.textMuted,
              size: 18,
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 10),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    return SizedBox(
      height: 36,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _filters.length,
        itemBuilder: (_, i) {
          final sel = _selectedFilter == i;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => setState(() => _selectedFilter = i),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: sel ? AdminColors.primary : AdminColors.card,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: sel ? AdminColors.primary : AdminColors.border,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  _filters[i],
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
        },
      ),
    );
  }

  Widget _buildCustomerList() {
    final items = _filtered;
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 80),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (_, i) => _buildCustomerCard(items[i]),
    );
  }

  Widget _buildCustomerCard(Map<String, dynamic> c) {
    final isBlocked = c['status'] == 'Diblokir';
    final levelColor = _levelColor(c['level'] as String);
    return AdminCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Row(
            children: [
              // Avatar
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: levelColor.withOpacity(0.15),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: levelColor.withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Text(
                    (c['name'] as String)[0],
                    style: GoogleFonts.newsreader(
                      color: levelColor,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          c['name'] as String,
                          style: GoogleFonts.inter(
                            color: AdminColors.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: levelColor.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            c['level'] as String,
                            style: GoogleFonts.inter(
                              color: levelColor,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      c['email'] as String,
                      style: GoogleFonts.inter(
                        color: AdminColors.textMuted,
                        fontSize: 11,
                      ),
                    ),
                    Text(
                      c['phone'] as String,
                      style: GoogleFonts.inter(
                        color: AdminColors.textMuted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AdminStatusBadge(
                    label: c['status'] as String,
                    color: isBlocked ? AdminColors.danger : AdminColors.success,
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () => _showActions(c),
                    child: Icon(
                      Icons.more_vert,
                      color: AdminColors.textSecondary,
                      size: 18,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Divider(height: 1, color: AdminColors.border),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _customerStat('${c['orders']}', 'Order', AdminColors.info),
              _customerStat(
                c['total'] as String,
                'Total Belanja',
                AdminColors.primary,
              ),
              _customerStat('${c['points']} pts', 'Poin', AdminColors.warning),
              _customerStat(
                'Bergabung ${c['joined']}',
                '',
                AdminColors.textMuted,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _customerStat(String value, String label, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.inter(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (label.isNotEmpty)
          Text(
            label,
            style: GoogleFonts.inter(
              color: AdminColors.textMuted,
              fontSize: 10,
            ),
          ),
      ],
    );
  }

  void _showActions(Map<String, dynamic> c) {
    final isBlocked = c['status'] == 'Diblokir';
    showModalBottomSheet(
      context: context,
      backgroundColor: AdminColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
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
              _actionTile(
                Icons.visibility_outlined,
                'Lihat Riwayat Order',
                AdminColors.textSecondary,
              ),
              _actionTile(
                Icons.chat_bubble_outline,
                'Kirim Pesan',
                AdminColors.info,
              ),
              _actionTile(
                Icons.military_tech_outlined,
                'Ubah Level Member',
                AdminColors.primary,
              ),
              _actionTile(
                isBlocked ? Icons.lock_open_outlined : Icons.block_outlined,
                isBlocked ? 'Aktifkan Akun' : 'Blokir Akun',
                AdminColors.danger,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _actionTile(IconData icon, String label, Color color) {
    return ListTile(
      dense: true,
      leading: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 16),
      ),
      title: Text(
        label,
        style: GoogleFonts.inter(color: AdminColors.textPrimary, fontSize: 13),
      ),
      onTap: () => Navigator.pop(context),
    );
  }
}
