import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'admin_components.dart';

class AdminChatScreen extends StatefulWidget {
  const AdminChatScreen({super.key});
  @override
  State<AdminChatScreen> createState() => _AdminChatScreenState();
}

class _AdminChatScreenState extends State<AdminChatScreen> {
  int _selectedChat = 0;
  // bool _showBroadcastSheet = false;
  final _controller = TextEditingController();
  final _scrollController = ScrollController();

  final _chats = [
    {
      'name': 'Siti Rahma',
      'lastMsg': 'Kak, pesanan saya sudah dikirim?',
      'time': '10:42',
      'unread': 2,
      'online': true,
      'order': '#SC-8821',
    },
    {
      'name': 'Dewi Ayu',
      'lastMsg': 'Terima kasih kak, sudah diterima 😊',
      'time': '09:15',
      'unread': 0,
      'online': true,
      'order': '#SC-8820',
    },
    {
      'name': 'Nur Fatimah',
      'lastMsg': 'Bisa custom ukuran lebih besar?',
      'time': 'Kmt',
      'unread': 1,
      'online': false,
      'order': '#CR-439',
    },
    {
      'name': 'Laila Nadia',
      'lastMsg': 'Oke kak, ditunggu ya',
      'time': 'Rab',
      'unread': 0,
      'online': false,
      'order': null,
    },
    {
      'name': 'Aisyah M.',
      'lastMsg': 'Kapan bisa COD kak?',
      'time': 'Sel',
      'unread': 3,
      'online': false,
      'order': '#SC-8818',
    },
  ];

  final List<List<Map<String, String>>> _messageGroups = [
    // Chat 0 - Siti Rahma
    [
      {
        'from': 'customer',
        'text': 'Halo kak, pesanan saya #SC-8821 sudah berapa lama prosesnya?',
        'time': '10:38',
      },
      {
        'from': 'admin',
        'text':
            'Halo Kak Siti 😊 Pesanannya sedang dalam proses packing ya, estimasi dikirim hari ini.',
        'time': '10:40',
      },
      {
        'from': 'customer',
        'text': 'Kak, pesanan saya sudah dikirim?',
        'time': '10:42',
      },
    ],
    // Chat 1 - Dewi Ayu
    [
      {
        'from': 'admin',
        'text': 'Halo Kak Dewi, ada yang bisa dibantu? 😊',
        'time': '09:10',
      },
      {
        'from': 'customer',
        'text': 'Kak paket saya sudah nyampe tadi pagi!',
        'time': '09:13',
      },
      {
        'from': 'customer',
        'text': 'Terima kasih kak, sudah diterima 😊',
        'time': '09:15',
      },
      {
        'from': 'admin',
        'text':
            'Alhamdulillah, senang mendengarnya Kak! Jangan lupa kasih review ya 🌟',
        'time': '09:16',
      },
    ],
    // Chat 2 - Nur Fatimah
    [
      {
        'from': 'customer',
        'text': 'Kak, saya mau tanya tentang custom request saya #CR-439',
        'time': 'Kmt 14:20',
      },
      {
        'from': 'customer',
        'text': 'Bisa custom ukuran lebih besar?',
        'time': 'Kmt 14:21',
      },
    ],
    // Chat 3 - Laila Nadia
    [
      {
        'from': 'admin',
        'text': 'Kak Laila, pesanan sedang kami proses ya.',
        'time': 'Rab 11:00',
      },
      {'from': 'customer', 'text': 'Oke kak, ditunggu ya', 'time': 'Rab 11:02'},
    ],
    // Chat 4 - Aisyah
    [
      {'from': 'customer', 'text': 'Kak ada COD ga?', 'time': 'Sel 09:00'},
      {'from': 'customer', 'text': 'Kapan bisa COD kak?', 'time': 'Sel 09:05'},
      {'from': 'customer', 'text': 'Halooo?', 'time': 'Sel 09:30'},
    ],
  ];

  final _quickReplies = [
    'Halo Kak! Ada yang bisa kami bantu? 😊',
    'Pesanan sedang diproses, estimasi dikirim hari ini.',
    'Maaf atas ketidaknyamanannya, kami segera follow up.',
    'Terima kasih sudah berbelanja di Salwabila! 🌟',
  ];

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      currentIndex: 7,
      title: 'Chat',
      actions: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AdminColors.primaryDim,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.campaign_outlined,
              color: AdminColors.primary,
              size: 18,
            ),
          ),
          onPressed: () => _showBroadcastDialog(context),
        ),
      ],
      body: Row(children: [_buildChatList(), _buildChatWindow()]),
    );
  }

  // ─── Chat List (Left Panel) ───────────────────────────────────────────────
  Widget _buildChatList() {
    return Container(
      width: 210,
      decoration: BoxDecoration(
        color: AdminColors.surface,
        border: Border(right: BorderSide(color: AdminColors.border)),
      ),
      child: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.all(10),
            child: Container(
              height: 36,
              decoration: BoxDecoration(
                color: AdminColors.card,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AdminColors.border),
              ),
              child: TextField(
                style: GoogleFonts.inter(
                  color: AdminColors.textPrimary,
                  fontSize: 12,
                ),
                decoration: InputDecoration(
                  hintText: 'Cari customer...',
                  hintStyle: GoogleFonts.inter(
                    color: AdminColors.textMuted,
                    fontSize: 12,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: AdminColors.textMuted,
                    size: 16,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                ),
              ),
            ),
          ),
          // Unread count
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AdminColors.primaryDim,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '${_chats.where((c) => (c['unread'] as int) > 0).length} belum dibaca',
                    style: GoogleFonts.inter(
                      color: AdminColors.primary,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Chat list
          Expanded(
            child: ListView.builder(
              itemCount: _chats.length,
              itemBuilder: (_, i) => _buildChatTile(i),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatTile(int i) {
    final c = _chats[i];
    final sel = _selectedChat == i;
    final unread = c['unread'] as int;

    return GestureDetector(
      onTap: () => setState(() => _selectedChat = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: sel ? AdminColors.primaryDim : Colors.transparent,
          border: sel
              ? Border(left: BorderSide(color: AdminColors.primary, width: 2.5))
              : null,
        ),
        child: Row(
          children: [
            // Avatar with online dot
            Stack(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: sel
                      ? AdminColors.primary.withOpacity(0.2)
                      : AdminColors.border,
                  child: Text(
                    (c['name'] as String)[0],
                    style: GoogleFonts.inter(
                      color: sel
                          ? AdminColors.primary
                          : AdminColors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (c['online'] as bool)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: AdminColors.success,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AdminColors.surface,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          c['name'] as String,
                          style: GoogleFonts.inter(
                            color: AdminColors.textPrimary,
                            fontSize: 12,
                            fontWeight: unread > 0
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        c['time'] as String,
                        style: GoogleFonts.inter(
                          color: AdminColors.textMuted,
                          fontSize: 9,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          c['lastMsg'] as String,
                          style: GoogleFonts.inter(
                            color: unread > 0
                                ? AdminColors.textSecondary
                                : AdminColors.textMuted,
                            fontSize: 10,
                            fontWeight: unread > 0
                                ? FontWeight.w500
                                : FontWeight.w400,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                      if (unread > 0) ...[
                        const SizedBox(width: 4),
                        Container(
                          width: 17,
                          height: 17,
                          decoration: BoxDecoration(
                            color: AdminColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '$unread',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF1A1814),
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Chat Window (Right Panel) ────────────────────────────────────────────
  Widget _buildChatWindow() {
    final chat = _chats[_selectedChat];
    final messages = _messageGroups[_selectedChat];

    return Expanded(
      child: Column(
        children: [
          // Chat header
          _buildChatHeader(chat),
          // Messages
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (_, i) => _buildBubble(messages[i]),
            ),
          ),
          // Quick replies
          _buildQuickReplies(),
          // Input bar
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildChatHeader(Map<String, dynamic> chat) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AdminColors.surface,
        border: Border(bottom: BorderSide(color: AdminColors.border)),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AdminColors.primaryDim,
                child: Text(
                  (chat['name'] as String)[0],
                  style: GoogleFonts.inter(
                    color: AdminColors.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (chat['online'] as bool)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 9,
                    height: 9,
                    decoration: BoxDecoration(
                      color: AdminColors.success,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AdminColors.surface,
                        width: 1.5,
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
              children: [
                Text(
                  chat['name'] as String,
                  style: GoogleFonts.inter(
                    color: AdminColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: chat['online'] as bool
                            ? AdminColors.success
                            : AdminColors.textMuted,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      chat['online'] as bool ? 'Online' : 'Offline',
                      style: GoogleFonts.inter(
                        color: chat['online'] as bool
                            ? AdminColors.success
                            : AdminColors.textMuted,
                        fontSize: 10,
                      ),
                    ),
                    if (chat['order'] != null) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AdminColors.primaryDim,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          chat['order'] as String,
                          style: GoogleFonts.inter(
                            color: AdminColors.primary,
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.more_vert,
              color: AdminColors.textSecondary,
              size: 18,
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildBubble(Map<String, String> m) {
    final isAdmin = m['from'] == 'admin';
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Align(
        alignment: isAdmin ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          constraints: const BoxConstraints(maxWidth: 240),
          decoration: BoxDecoration(
            color: isAdmin ? AdminColors.primary : AdminColors.card,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(12),
              topRight: const Radius.circular(12),
              bottomLeft: Radius.circular(isAdmin ? 12 : 2),
              bottomRight: Radius.circular(isAdmin ? 2 : 12),
            ),
            border: isAdmin ? null : Border.all(color: AdminColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                m['text']!,
                style: GoogleFonts.inter(
                  color: isAdmin
                      ? const Color(0xFF1A1814)
                      : AdminColors.textPrimary,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 3),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    m['time']!,
                    style: GoogleFonts.inter(
                      color: isAdmin
                          ? const Color(0xFF1A1814).withOpacity(0.5)
                          : AdminColors.textMuted,
                      fontSize: 9,
                    ),
                  ),
                  if (isAdmin) ...[
                    const SizedBox(width: 3),
                    Icon(
                      Icons.done_all_rounded,
                      size: 12,
                      color: const Color(0xFF1A1814).withOpacity(0.5),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickReplies() {
    return Container(
      height: 36,
      margin: const EdgeInsets.only(bottom: 4),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _quickReplies.length,
        itemBuilder: (_, i) => Padding(
          padding: const EdgeInsets.only(right: 6),
          child: GestureDetector(
            onTap: () => setState(() => _controller.text = _quickReplies[i]),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: AdminColors.card,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AdminColors.border),
              ),
              alignment: Alignment.center,
              child: Text(
                _quickReplies[i].length > 30
                    ? '${_quickReplies[i].substring(0, 28)}...'
                    : _quickReplies[i],
                style: GoogleFonts.inter(
                  color: AdminColors.textSecondary,
                  fontSize: 10,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AdminColors.surface,
        border: Border(top: BorderSide(color: AdminColors.border)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              Icons.attach_file_rounded,
              color: AdminColors.textSecondary,
              size: 20,
            ),
            onPressed: () {},
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AdminColors.card,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AdminColors.border),
              ),
              child: TextField(
                controller: _controller,
                style: GoogleFonts.inter(
                  color: AdminColors.textPrimary,
                  fontSize: 13,
                ),
                decoration: InputDecoration(
                  hintText: 'Ketik balasan...',
                  hintStyle: GoogleFonts.inter(
                    color: AdminColors.textMuted,
                    fontSize: 13,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                ),
                onSubmitted: (_) => _sendMessage(),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: _sendMessage,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AdminColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.send_rounded,
                color: Color(0xFF1A1814),
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      _messageGroups[_selectedChat].add({
        'from': 'admin',
        'text': _controller.text.trim(),
        'time': 'Baru saja',
      });
      _controller.clear();
    });
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  void _showBroadcastDialog(BuildContext context) {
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
            Row(
              children: [
                Icon(
                  Icons.campaign_outlined,
                  color: AdminColors.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Broadcast Notifikasi',
                  style: GoogleFonts.newsreader(
                    color: AdminColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Target Penerima',
              style: GoogleFonts.inter(
                color: AdminColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children:
                  [
                        'Semua Customer',
                        'Gold Member',
                        'Platinum Member',
                        'Pelanggan Aktif',
                      ]
                      .map(
                        (t) => GestureDetector(
                          onTap: () {},
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AdminColors.card,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AdminColors.border),
                            ),
                            child: Text(
                              t,
                              style: GoogleFonts.inter(
                                color: AdminColors.textSecondary,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
            ),
            const SizedBox(height: 16),
            Text(
              'Pesan',
              style: GoogleFonts.inter(
                color: AdminColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              maxLines: 4,
              style: GoogleFonts.inter(
                color: AdminColors.textPrimary,
                fontSize: 13,
              ),
              decoration: InputDecoration(
                hintText: 'Tulis pesan broadcast...',
                hintStyle: GoogleFonts.inter(color: AdminColors.textMuted),
                filled: true,
                fillColor: AdminColors.bg,
                contentPadding: const EdgeInsets.all(14),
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
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AdminColors.primary,
                  foregroundColor: const Color(0xFF1A1814),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.send_rounded, size: 16),
                label: Text(
                  'Kirim Broadcast',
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
}
