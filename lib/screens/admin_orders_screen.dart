import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'admin_components.dart';

class AdminOrdersScreen extends StatefulWidget {
  const AdminOrdersScreen({super.key});
  @override
  State<AdminOrdersScreen> createState() => _AdminOrdersScreenState();
}

class _AdminOrdersScreenState extends State<AdminOrdersScreen> {
  int _selectedTab = 0;
  final _tabs = ['Semua', 'Diproses', 'Dikirim', 'Selesai', 'Dibatalkan'];

  final _orders = [
    {
      'id': '#SC-8821',
      'customer': 'Siti Rahma',
      'item': 'Silk Gamis Luxe',
      'qty': 1,
      'total': 'Rp 1.800.000',
      'status': 'Diproses',
      'date': '12 Jun 2026',
      'address': 'Jl. Merdeka No. 14, Semarang',
    },
    {
      'id': '#SC-8820',
      'customer': 'Dewi Ayu',
      'item': 'Midnight Kaftan',
      'qty': 2,
      'total': 'Rp 4.500.000',
      'status': 'Dikirim',
      'date': '11 Jun 2026',
      'address': 'Jl. Sudirman No. 88, Jakarta',
    },
    {
      'id': '#SC-8819',
      'customer': 'Nur Fatimah',
      'item': 'Pastel Floral Tunik',
      'qty': 1,
      'total': 'Rp 1.275.000',
      'status': 'Selesai',
      'date': '10 Jun 2026',
      'address': 'Jl. Diponegoro No. 5, Surabaya',
    },
    {
      'id': '#SC-8818',
      'customer': 'Aisyah M.',
      'item': 'Sovereign Abaya',
      'qty': 1,
      'total': 'Rp 1.650.000',
      'status': 'Selesai',
      'date': '9 Jun 2026',
      'address': 'Jl. Ahmad Yani No. 22, Bandung',
    },
    {
      'id': '#SC-8817',
      'customer': 'Laila Nadia',
      'item': 'Artisan Vest Set',
      'qty': 1,
      'total': 'Rp 2.625.000',
      'status': 'Dibatalkan',
      'date': '8 Jun 2026',
      'address': 'Jl. Gatot Subroto No. 3, Medan',
    },
  ];

  List<Map<String, dynamic>> get _filteredOrders {
    if (_selectedTab == 0) return _orders;
    return _orders.where((o) => o['status'] == _tabs[_selectedTab]).toList();
  }

  Color _statusColor(String s) {
    if (s == 'Diproses') return AdminColors.warning;
    if (s == 'Dikirim') return AdminColors.info;
    if (s == 'Selesai') return AdminColors.success;
    return AdminColors.danger;
  }

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      currentIndex: 2,
      title: 'Order',
      body: Column(
        children: [
          _buildTabs(),
          _buildSearch(),
          _buildCountBar(),
          Expanded(child: _buildOrderList()),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      decoration: BoxDecoration(
        color: AdminColors.surface,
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

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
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
                  hintText: 'Cari order ID, nama customer...',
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
          ),
          const SizedBox(width: 8),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AdminColors.card,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AdminColors.border),
            ),
            child: Icon(
              Icons.filter_list_rounded,
              color: AdminColors.textSecondary,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      child: Row(
        children: [
          Text(
            '${_filteredOrders.length} order',
            style: GoogleFonts.inter(
              color: AdminColors.textMuted,
              fontSize: 12,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {},
            child: Row(
              children: [
                Icon(
                  Icons.sort_rounded,
                  size: 14,
                  color: AdminColors.textSecondary,
                ),
                const SizedBox(width: 4),
                Text(
                  'Terbaru',
                  style: GoogleFonts.inter(
                    color: AdminColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderList() {
    final orders = _filteredOrders;
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 80),
      itemCount: orders.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (_, i) => _buildOrderCard(orders[i]),
    );
  }

  Widget _buildOrderCard(Map<String, dynamic> o) {
    final status = o['status'] as String;
    return AdminCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    o['id'],
                    style: GoogleFonts.inter(
                      color: AdminColors.primary,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    o['date'],
                    style: GoogleFonts.inter(
                      color: AdminColors.textMuted,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              AdminStatusBadge(label: status, color: _statusColor(status)),
            ],
          ),
          const SizedBox(height: 10),
          Divider(height: 1, color: AdminColors.border),
          const SizedBox(height: 10),
          // Customer
          _infoRow(Icons.person_outline, o['customer'], bold: true),
          const SizedBox(height: 5),
          // Item
          _infoRow(Icons.shopping_bag_outlined, '${o['item']} × ${o['qty']}'),
          const SizedBox(height: 5),
          // Address
          _infoRow(Icons.location_on_outlined, o['address']),
          const SizedBox(height: 10),
          // Total
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Pembayaran',
                style: GoogleFonts.inter(
                  color: AdminColors.textMuted,
                  fontSize: 12,
                ),
              ),
              Text(
                o['total'],
                style: GoogleFonts.inter(
                  color: AdminColors.primary,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          // Action buttons
          if (status == 'Diproses') ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: AdminColors.danger.withOpacity(0.5),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () => _confirmCancel(o['id']),
                    child: Text(
                      'Batalkan',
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
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.local_shipping_outlined, size: 14),
                    label: Text(
                      'Proses → Kirim',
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
          if (status == 'Dikirim') ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AdminColors.info.withOpacity(0.5)),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {},
                icon: Icon(
                  Icons.track_changes_outlined,
                  size: 14,
                  color: AdminColors.info,
                ),
                label: Text(
                  'Lacak Pengiriman',
                  style: GoogleFonts.inter(
                    color: AdminColors.info,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text, {bool bold = false}) {
    return Row(
      children: [
        Icon(icon, size: 13, color: AdminColors.textSecondary),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.inter(
              color: bold ? AdminColors.textPrimary : AdminColors.textSecondary,
              fontSize: 12,
              fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  void _confirmCancel(String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AdminColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AdminColors.border),
        ),
        title: Text(
          'Batalkan Order?',
          style: GoogleFonts.newsreader(
            color: AdminColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          'Order $id akan dibatalkan.',
          style: GoogleFonts.inter(
            color: AdminColors.textSecondary,
            fontSize: 13,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Kembali',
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
              'Batalkan',
              style: GoogleFonts.inter(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
