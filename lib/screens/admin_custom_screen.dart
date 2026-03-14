import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'admin_components.dart';

class AdminCustomScreen extends StatefulWidget {
  const AdminCustomScreen({super.key});
  @override
  State<AdminCustomScreen> createState() => _AdminCustomScreenState();
}

class _AdminCustomScreenState extends State<AdminCustomScreen> {
  int _selectedTab = 0;
  final _tabs = ['Semua', 'Menunggu', 'Disetujui', 'Ditolak'];

  final _requests = [
    {
      'id': '#CR-441',
      'customer': 'Siti Rahma',
      'dress': 'Custom Abaya Emerald',
      'material': 'Pure Silk',
      'size': 'Custom L',
      'budget': 'Rp 2.500.000',
      'date': '12 Jun 2026',
      'status': 'Menunggu',
      'notes': 'Warna hijau zamrud, bordir emas di bagian kerah dan lengan',
      'measurements': {
        'Bust': '96',
        'Waist': '78',
        'Hips': '102',
        'Length': '145',
      },
    },
    {
      'id': '#CR-440',
      'customer': 'Dewi Ayu',
      'dress': 'Royal Kaftan Brocade',
      'material': 'Brocade',
      'size': 'Custom M',
      'budget': 'Rp 3.200.000',
      'date': '10 Jun 2026',
      'status': 'Disetujui',
      'notes': 'Model lengan balon, panjang 140cm, warna navy',
      'measurements': {
        'Bust': '88',
        'Waist': '70',
        'Hips': '94',
        'Length': '140',
      },
    },
    {
      'id': '#CR-439',
      'customer': 'Laila Nadia',
      'dress': 'Modern Gamis Lace',
      'material': 'French Lace',
      'size': 'Custom XL',
      'budget': 'Rp 1.800.000',
      'date': '8 Jun 2026',
      'status': 'Ditolak',
      'notes': 'Budget tidak mencukupi untuk bahan French Lace yang diminta',
      'measurements': {
        'Bust': '104',
        'Waist': '86',
        'Hips': '110',
        'Length': '150',
      },
    },
    {
      'id': '#CR-438',
      'customer': 'Aisyah M.',
      'dress': 'Elegant Tunik Chiffon',
      'material': 'Silk Chiffon',
      'size': 'Custom S',
      'budget': 'Rp 1.200.000',
      'date': '6 Jun 2026',
      'status': 'Menunggu',
      'notes': 'Potongan A-line, panjang selutut, warna dusty pink',
      'measurements': {
        'Bust': '82',
        'Waist': '64',
        'Hips': '88',
        'Length': '100',
      },
    },
  ];

  List<Map<String, dynamic>> get _filtered {
    if (_selectedTab == 0) return _requests;
    return _requests.where((r) => r['status'] == _tabs[_selectedTab]).toList();
  }

  Color _statusColor(String s) {
    if (s == 'Menunggu') return AdminColors.warning;
    if (s == 'Disetujui') return AdminColors.success;
    return AdminColors.danger;
  }

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      currentIndex: 3,
      title: 'Custom',
      body: Column(
        children: [
          _buildHeader(),
          _buildTabs(),
          Expanded(child: _buildList()),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      child: Row(
        children: [
          _statPill(
            '${_requests.where((r) => r['status'] == 'Menunggu').length} Menunggu',
            AdminColors.warning,
          ),
          const SizedBox(width: 8),
          _statPill(
            '${_requests.where((r) => r['status'] == 'Disetujui').length} Disetujui',
            AdminColors.success,
          ),
          const SizedBox(width: 8),
          _statPill(
            '${_requests.where((r) => r['status'] == 'Ditolak').length} Ditolak',
            AdminColors.danger,
          ),
        ],
      ),
    );
  }

  Widget _statPill(String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: color,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AdminColors.border)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(_tabs.length, (i) {
            final sel = _selectedTab == i;
            return GestureDetector(
              onTap: () => setState(() => _selectedTab = i),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: sel ? AdminColors.primary : Colors.transparent,
                      width: 2,
                    ),
                  ),
                ),
                child: Text(
                  _tabs[i],
                  style: GoogleFonts.inter(
                    color: sel
                        ? AdminColors.primary
                        : AdminColors.textSecondary,
                    fontSize: 13,
                    fontWeight: sel ? FontWeight.w700 : FontWeight.w400,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildList() {
    final items = _filtered;
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (_, i) => _buildCard(items[i]),
    );
  }

  Widget _buildCard(Map<String, dynamic> r) {
    final status = r['status'] as String;
    final measurements = r['measurements'] as Map<String, String>;
    return AdminCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                r['id'],
                style: GoogleFonts.inter(
                  color: AdminColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Row(
                children: [
                  Text(
                    r['date'] as String,
                    style: GoogleFonts.inter(
                      color: AdminColors.textMuted,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(width: 8),
                  AdminStatusBadge(label: status, color: _statusColor(status)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            r['dress'] as String,
            style: GoogleFonts.newsreader(
              color: AdminColors.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w700,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 6),
          // Info chips
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              _chip(Icons.person_outline, r['customer'] as String),
              _chip(Icons.texture, r['material'] as String),
              _chip(Icons.straighten, r['size'] as String),
              _chip(Icons.payments_outlined, r['budget'] as String),
            ],
          ),
          const SizedBox(height: 10),
          // Measurements grid
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AdminColors.bg,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AdminColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ukuran (cm)',
                  style: GoogleFonts.inter(
                    color: AdminColors.textMuted,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: measurements.entries
                      .map(
                        (e) => Expanded(
                          child: Column(
                            children: [
                              Text(
                                e.key,
                                style: GoogleFonts.inter(
                                  color: AdminColors.textMuted,
                                  fontSize: 9,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              Text(
                                e.value,
                                style: GoogleFonts.inter(
                                  color: AdminColors.textPrimary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Notes
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AdminColors.primaryDim.withOpacity(0.3),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AdminColors.primary.withOpacity(0.15)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.notes_outlined,
                  size: 13,
                  color: AdminColors.primary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    r['notes'] as String,
                    style: GoogleFonts.inter(
                      color: AdminColors.textSecondary,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Action buttons
          if (status == 'Menunggu') ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: AdminColors.danger.withOpacity(0.4),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () => _showRejectDialog(r['id'] as String),
                    icon: Icon(
                      Icons.close_rounded,
                      size: 14,
                      color: AdminColors.danger,
                    ),
                    label: Text(
                      'Tolak',
                      style: GoogleFonts.inter(
                        color: AdminColors.danger,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AdminColors.primary,
                      foregroundColor: const Color(0xFF1A1814),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.check_rounded, size: 14),
                    label: Text(
                      'Setujui & Beri Harga',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _chip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AdminColors.bg,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AdminColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: AdminColors.textSecondary),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              color: AdminColors.textSecondary,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  void _showRejectDialog(String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AdminColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AdminColors.border),
        ),
        title: Text(
          'Tolak Request?',
          style: GoogleFonts.newsreader(
            color: AdminColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Berikan alasan penolakan untuk $id:',
              style: GoogleFonts.inter(
                color: AdminColors.textSecondary,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              maxLines: 3,
              style: GoogleFonts.inter(
                color: AdminColors.textPrimary,
                fontSize: 13,
              ),
              decoration: InputDecoration(
                hintText: 'e.g. Budget tidak mencukupi...',
                hintStyle: GoogleFonts.inter(color: AdminColors.textMuted),
                filled: true,
                fillColor: AdminColors.bg,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: AdminColors.border),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Batal',
              style: GoogleFonts.inter(color: AdminColors.textSecondary),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AdminColors.danger,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Tolak',
              style: GoogleFonts.inter(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
