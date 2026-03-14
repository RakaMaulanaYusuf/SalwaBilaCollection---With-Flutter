import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'admin_components.dart';

class AdminProductsScreen extends StatefulWidget {
  const AdminProductsScreen({super.key});

  @override
  State<AdminProductsScreen> createState() => _AdminProductsScreenState();
}

class _AdminProductsScreenState extends State<AdminProductsScreen> {
  int _selectedCategory = 0;
  final _categories = ['Semua', 'Gamis', 'Kaftan', 'Tunik', 'Abaya'];

  final _products = [
    {
      'name': 'Silk Gamis Luxe',
      'category': 'Gamis',
      'price': 'Rp 1.800.000',
      'stock': 12,
      'sold': 48,
      'status': 'Aktif',
      'image': 'assets/foto1.jpg',
    },
    {
      'name': 'Midnight Kaftan',
      'category': 'Kaftan',
      'price': 'Rp 2.250.000',
      'stock': 8,
      'sold': 36,
      'status': 'Aktif',
      'image': 'assets/foto2.jpg',
    },
    {
      'name': 'Pastel Floral Tunik',
      'category': 'Tunik',
      'price': 'Rp 1.275.000',
      'stock': 0,
      'sold': 29,
      'status': 'Habis',
      'image': 'assets/foto3.jpg',
    },
    {
      'name': 'Sovereign Abaya',
      'category': 'Abaya',
      'price': 'Rp 1.650.000',
      'stock': 5,
      'sold': 22,
      'status': 'Aktif',
      'image': 'assets/foto4.jpg',
    },
    {
      'name': 'Artisan Vest Set',
      'category': 'Gamis',
      'price': 'Rp 2.625.000',
      'stock': 3,
      'sold': 15,
      'status': 'Aktif',
      'image': 'assets/foto5.jpg',
    },
    {
      'name': 'Emerald Velvet Wrap',
      'category': 'Kaftan',
      'price': 'Rp 2.175.000',
      'stock': 7,
      'sold': 18,
      'status': 'Aktif',
      'image': 'assets/foto6.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      currentIndex: 1,
      title: 'Produk',
      fab: FloatingActionButton.extended(
        backgroundColor: AdminColors.primary,
        foregroundColor: const Color(0xFF1A1814),
        icon: const Icon(Icons.add_rounded),
        label: Text(
          'Tambah',
          style: GoogleFonts.inter(fontWeight: FontWeight.w700),
        ),
        onPressed: () => _showAddProductSheet(context),
      ),
      body: Column(
        children: [
          _buildSearchAndFilter(),
          _buildCategoryTabs(),
          Expanded(child: _buildProductList()),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilter() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 42,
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
                  hintText: 'Cari produk...',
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
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AdminColors.card,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AdminColors.border),
            ),
            child: Icon(
              Icons.tune_rounded,
              color: AdminColors.textSecondary,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        itemBuilder: (_, i) {
          final selected = _selectedCategory == i;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => setState(() => _selectedCategory = i),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: selected ? AdminColors.primary : AdminColors.card,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: selected ? AdminColors.primary : AdminColors.border,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  _categories[i],
                  style: GoogleFonts.inter(
                    color: selected
                        ? const Color(0xFF1A1814)
                        : AdminColors.textSecondary,
                    fontSize: 12,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductList() {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
      itemCount: _products.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (_, i) => _buildProductTile(_products[i]),
    );
  }

  Widget _buildProductTile(Map<String, dynamic> p) {
    final isHabis = p['status'] == 'Habis';
    final stockLow = (p['stock'] as int) <= 3 && !isHabis;

    return AdminCard(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: 64,
              height: 64,
              color: AdminColors.border,
              child: Image.asset(
                p['image'],
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    Icon(Icons.image_outlined, color: AdminColors.textMuted),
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
                    Expanded(
                      child: Text(
                        p['name'],
                        style: GoogleFonts.inter(
                          color: AdminColors.textPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    AdminStatusBadge(
                      label: p['status'],
                      color: isHabis ? AdminColors.danger : AdminColors.success,
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  p['price'],
                  style: GoogleFonts.inter(
                    color: AdminColors.primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 12,
                      color: stockLow
                          ? AdminColors.warning
                          : AdminColors.textMuted,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Stok: ${p['stock']}',
                      style: GoogleFonts.inter(
                        color: stockLow
                            ? AdminColors.warning
                            : AdminColors.textMuted,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Icon(
                      Icons.shopping_bag_outlined,
                      size: 12,
                      color: AdminColors.textMuted,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${p['sold']} terjual',
                      style: GoogleFonts.inter(
                        color: AdminColors.textMuted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            children: [
              GestureDetector(
                onTap: () => _showEditProductSheet(context, p),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AdminColors.primaryDim,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.edit_outlined,
                    color: AdminColors.primary,
                    size: 16,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              GestureDetector(
                onTap: () => _confirmDelete(context, p['name']),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AdminColors.danger.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.delete_outline,
                    color: AdminColors.danger,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showAddProductSheet(BuildContext context) =>
      _showProductSheet(context, null);

  void _showEditProductSheet(BuildContext context, Map<String, dynamic> p) =>
      _showProductSheet(context, p);

  void _showProductSheet(BuildContext context, Map<String, dynamic>? product) {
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
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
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
                product == null ? 'Tambah Produk' : 'Edit Produk',
                style: GoogleFonts.newsreader(
                  color: AdminColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 20),
              // Upload Image
              GestureDetector(
                child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: AdminColors.card,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AdminColors.primary.withOpacity(0.3),
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_photo_alternate_outlined,
                        color: AdminColors.primary,
                        size: 28,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Upload Foto Produk',
                        style: GoogleFonts.inter(
                          color: AdminColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _adminTextField(
                'Nama Produk',
                hint: product?['name'] ?? 'e.g. Silk Gamis Luxe',
              ),
              const SizedBox(height: 12),
              _adminTextField(
                'Harga',
                hint: product?['price'] ?? 'Rp 0',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _adminTextField(
                      'Stok',
                      hint: '${product?['stock'] ?? 0}',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _adminDropdown('Kategori', _categories.sublist(1)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _adminTextField(
                'Deskripsi',
                hint: 'Deskripsi produk...',
                maxLines: 3,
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
                    product == null ? 'Simpan Produk' : 'Update Produk',
                    style: GoogleFonts.inter(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, String name) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AdminColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AdminColors.border),
        ),
        title: Text(
          'Hapus Produk?',
          style: GoogleFonts.newsreader(
            color: AdminColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          'Produk "$name" akan dihapus permanen.',
          style: GoogleFonts.inter(
            color: AdminColors.textSecondary,
            fontSize: 13,
          ),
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
              'Hapus',
              style: GoogleFonts.inter(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _adminTextField(
    String label, {
    String? hint,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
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
          maxLines: maxLines,
          keyboardType: keyboardType,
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

  Widget _adminDropdown(String label, List<String> items) {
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
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AdminColors.bg,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AdminColors.border),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              dropdownColor: AdminColors.card,
              isExpanded: true,
              hint: Text(
                items.first,
                style: GoogleFonts.inter(
                  color: AdminColors.textPrimary,
                  fontSize: 13,
                ),
              ),
              items: items
                  .map(
                    (v) => DropdownMenuItem(
                      value: v,
                      child: Text(
                        v,
                        style: GoogleFonts.inter(
                          color: AdminColors.textPrimary,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (_) {},
            ),
          ),
        ),
      ],
    );
  }
}
