import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Data dummy untuk grid favorit
  final List<Map<String, String>> _favorites = const [
    {'title': 'Zzz', 'image': 'https://picsum.photos/seed/1/100'},
    {'title': 'Tulus', 'image': 'https://picsum.photos/seed/2/100'},
    {'title': 'arduino solid', 'image': 'https://picsum.photos/seed/3/100'},
    {'title': 'N', 'image': 'https://picsum.photos/seed/4/100'},
    {
      'title': 'Untuk Dunia, Cinta, dan Kotornya',
      'image': 'https://picsum.photos/seed/5/100',
    },
    {'title': 'Sheila On 7', 'image': 'https://picsum.photos/seed/6/100'},
    {'title': 'Nadhif Basalamah', 'image': 'https://picsum.photos/seed/7/100'},
    {'title': 'Chrisye', 'image': 'https://picsum.photos/seed/8/100'},
  ];

  // Data dummy untuk list lagu
  final List<Map<String, String>> _recentTracks = const [
    {
      'title': 'Pikiran Yang Matang',
      'artist': 'Perunggu',
      'image': 'https://picsum.photos/seed/11/100',
    },
    {
      'title': 'Kontemplasi',
      'artist': 'Alkateri',
      'image': 'https://picsum.photos/seed/12/100',
    },
    {
      'title': 'NEXT TO ME, AGAIN',
      'artist': 'PRYVT',
      'image': 'https://picsum.photos/seed/13/100',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 16),
              _buildFavoriteGrid(),
              const SizedBox(height: 28),
              _buildSectionTitle('Sering kamu putar baru-baru ini'),
              const SizedBox(height: 8),
              _buildRecentlyPlayed(),
              const SizedBox(height: 28),
              _buildSectionTitle('Baru saja didengar'),
              const SizedBox(height: 12),
              _buildRecentlyHeard(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ───────────────────────────────────────────
  // HEADER: avatar + filter chips
  // ───────────────────────────────────────────
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 18,
            backgroundImage: NetworkImage('https://i.pravatar.cc/100'),
          ),
          const SizedBox(width: 12),
          _filterChip('Semua', isSelected: true),
          const SizedBox(width: 8),
          _filterChip('Musik'),
          const SizedBox(width: 8),
          _filterChip('Podcast'),
        ],
      ),
    );
  }

  Widget _filterChip(String label, {bool isSelected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF1DB954) : const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.black : Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }

  // ───────────────────────────────────────────
  // GRID 2 KOLOM: playlist / artis favorit
  // ───────────────────────────────────────────
  Widget _buildFavoriteGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3.5,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: _favorites.length,
        itemBuilder: (context, index) {
          final item = _favorites[index];
          return Container(
            decoration: BoxDecoration(
              color: const Color(0xFF2A2A2A),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(4),
                    bottomLeft: Radius.circular(4),
                  ),
                  child: Image.network(
                    item['image']!,
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    item['title']!,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      color: Colors.white,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 6),
              ],
            ),
          );
        },
      ),
    );
  }

  // ───────────────────────────────────────────
  // SECTION TITLE
  // ───────────────────────────────────────────
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  // ───────────────────────────────────────────
  // LIST VERTIKAL: sering diputar
  // ───────────────────────────────────────────
  Widget _buildRecentlyPlayed() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _recentTracks.length,
      itemBuilder: (context, index) {
        final track = _recentTracks[index];
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Image.network(
              track['image']!,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            track['title']!,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          subtitle: Text(
            track['artist']!,
            style: const TextStyle(color: Colors.grey),
          ),
          trailing: const Icon(Icons.more_vert, color: Colors.grey),
        );
      },
    );
  }

  // ───────────────────────────────────────────
  // LIST HORIZONTAL: baru saja didengar
  // ───────────────────────────────────────────
  Widget _buildRecentlyHeard() {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 5,
        itemBuilder: (context, index) {
          return Container(
            width: 140,
            margin: const EdgeInsets.only(right: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.network(
                    'https://picsum.photos/seed/${index + 20}/200',
                    width: 140,
                    height: 140,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Album ${index + 1}',
                  style: const TextStyle(fontSize: 13, color: Colors.white),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ───────────────────────────────────────────
  // BOTTOM NAVIGATION BAR
  // ───────────────────────────────────────────
  Widget _buildBottomNav() {
    return BottomNavigationBar(
      backgroundColor: const Color(0xFF121212),
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      currentIndex: 0,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Cari'),
        BottomNavigationBarItem(
          icon: Icon(Icons.library_music),
          label: 'Koleksi',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.podcasts), label: 'Premium'),
      ],
    );
  }
}
