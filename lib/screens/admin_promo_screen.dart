import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'admin_components.dart';

class AdminPromoScreen extends StatefulWidget {
  const AdminPromoScreen({super.key});
  @override
  State<AdminPromoScreen> createState() => _AdminPromoScreenState();
}

class _AdminPromoScreenState extends State<AdminPromoScreen> {
  final List<Map<String, dynamic>> _promos = [
    {
      'code': 'SALWA20',
      'desc': 'Diskon untuk semua produk',
      'type': 'Persen',
      'value': '20%',
      'minOrder': 'Rp 500K',
      'used': 48,
      'limit': 100,
      'expiry': '30 Jun 2026',
      'active': true,
      'color': AdminColors.primary,
    },
    {
      'code': 'MEMBER50K',
      'desc': 'Khusus member terdaftar',
      'type': 'Potongan',
      'value': 'Rp 50K',
      'minOrder': 'Rp 1Jt',
      'used': 120,
      'limit': 200,
      'expiry': '15 Jul 2026',
      'active': true,
      'color': AdminColors.info,
    },
    {
      'code': 'FLASHSALE',
      'desc': 'Flash sale terbatas',
      'type': 'Persen',
      'value': '30%',
      'minOrder': 'Rp 2Jt',
      'used': 15,
      'limit': 50,
      'expiry': '14 Jun 2026',
      'active': true,
      'color': AdminColors.warning,
    },
    {
      'code': 'NEWUSER',
      'desc': 'Pengguna baru Salwabila',
      'type': 'Persen',
      'value': '15%',
      'minOrder': 'Rp 300K',
      'used': 200,
      'limit': 200,
      'expiry': '1 Jun 2026',
      'active': false,
      'color': AdminColors.textMuted,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      currentIndex: 5,
      title: 'Promo',
      fab: FloatingActionButton.extended(
        backgroundColor: AdminColors.primary,
        foregroundColor: const Color(0xFF1A1814),
        icon: const Icon(Icons.add_rounded),
        label: Text(
          'Buat Promo',
          style: GoogleFonts.inter(fontWeight: FontWeight.w700),
        ),
        onPressed: () => _showCreateSheet(context),
      ),
      body: Column(
        children: [
          _buildSummary(),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 100),
              itemCount: _promos.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) => _buildPromoCard(_promos[i], i),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummary() {
    final active = _promos.where((p) => p['active'] as bool).length;
    final totalUsed = _promos.fold<int>(
      0,
      (sum, p) => sum + (p['used'] as int),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
      child: Row(
        children: [
          _summaryCard(
            '$active Aktif',
            Icons.check_circle_outline,
            AdminColors.success,
          ),
          const SizedBox(width: 8),
          _summaryCard(
            '${_promos.length - active} Nonaktif',
            Icons.cancel_outlined,
            AdminColors.danger,
          ),
          const SizedBox(width: 8),
          _summaryCard(
            '$totalUsed Dipakai',
            Icons.people_outline,
            AdminColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _summaryCard(String label, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 5),
            Text(
              label,
              style: GoogleFonts.inter(
                color: color,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoCard(Map<String, dynamic> p, int index) {
    final isActive = p['active'] as bool;
    final usedPct = ((p['used'] as int) / (p['limit'] as int)).clamp(0.0, 1.0);
    final color = p['color'] as Color;
    final isFull = usedPct >= 1.0;

    return AdminCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Voucher icon block
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: color.withOpacity(0.25)),
                ),
                child: Icon(Icons.local_offer_rounded, color: color, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          p['code'] as String,
                          style: GoogleFonts.inter(
                            color: color,
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (isFull)
                          AdminStatusBadge(
                            label: 'Habis',
                            color: AdminColors.danger,
                          ),
                      ],
                    ),
                    Text(
                      p['desc'] as String,
                      style: GoogleFonts.inter(
                        color: AdminColors.textMuted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: isActive,
                onChanged: (val) =>
                    setState(() => _promos[index]['active'] = val),
                activeColor: AdminColors.primary,
                inactiveThumbColor: AdminColors.textMuted,
                inactiveTrackColor: AdminColors.border,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Info grid
          Row(
            children: [
              _infoBox('Nilai', p['value'] as String, color),
              const SizedBox(width: 8),
              _infoBox(
                'Min. Order',
                p['minOrder'] as String,
                AdminColors.textSecondary,
              ),
              const SizedBox(width: 8),
              _infoBox(
                'Berlaku s/d',
                p['expiry'] as String,
                AdminColors.textSecondary,
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Usage bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Penggunaan',
                style: GoogleFonts.inter(
                  color: AdminColors.textMuted,
                  fontSize: 11,
                ),
              ),
              Text(
                '${p['used']}/${p['limit']} (${(usedPct * 100).toInt()}%)',
                style: GoogleFonts.inter(
                  color: isFull
                      ? AdminColors.danger
                      : AdminColors.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: usedPct,
              backgroundColor: AdminColors.border,
              color: isFull ? AdminColors.danger : color,
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () => _showCreateSheet(context, promo: p),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AdminColors.primaryDim,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.edit_outlined,
                        size: 13,
                        color: AdminColors.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Edit',
                        style: GoogleFonts.inter(
                          color: AdminColors.primary,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AdminColors.danger.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.delete_outline,
                        size: 13,
                        color: AdminColors.danger,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Hapus',
                        style: GoogleFonts.inter(
                          color: AdminColors.danger,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoBox(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
        decoration: BoxDecoration(
          color: AdminColors.bg,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AdminColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.inter(
                color: AdminColors.textMuted,
                fontSize: 9,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: GoogleFonts.inter(
                color: color,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCreateSheet(BuildContext context, {Map<String, dynamic>? promo}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AdminColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 24,
          right: 24,
          top: 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AdminColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              promo == null ? 'Buat Promo Baru' : 'Edit Promo',
              style: GoogleFonts.newsreader(
                color: AdminColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w700,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 20),
            _field('Kode Voucher', hint: promo?['code'] ?? 'e.g. SALWA20'),
            const SizedBox(height: 12),
            _field(
              'Deskripsi',
              hint: promo?['desc'] ?? 'Keterangan singkat promo',
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _field('Nilai Diskon', hint: promo?['value'] ?? '20%'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _field(
                    'Min. Order',
                    hint: promo?['minOrder'] ?? 'Rp 500.000',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _field(
                    'Batas Pakai',
                    hint: '${promo?['limit'] ?? 100}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _field(
                    'Berlaku Hingga',
                    hint: promo?['expiry'] ?? 'dd MMM yyyy',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AdminColors.primary,
                  foregroundColor: const Color(0xFF1A1814),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: Text(
                  promo == null ? 'Simpan Promo' : 'Update Promo',
                  style: GoogleFonts.inter(fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _field(String label, {String hint = ''}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            color: AdminColors.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          style: GoogleFonts.inter(
            color: AdminColors.textPrimary,
            fontSize: 13,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.inter(
              color: AdminColors.textMuted,
              fontSize: 13,
            ),
            filled: true,
            fillColor: AdminColors.bg,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AdminColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AdminColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}
