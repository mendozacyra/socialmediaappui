import 'package:flutter/material.dart';

void main() {
  runApp(const GirlyApp());
}

class GirlyApp extends StatelessWidget {
  const GirlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blossom',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE91E8C),
          brightness: Brightness.light,
        ),
        fontFamily: 'Georgia',
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

// ─── DATA MODELS ───────────────────────────────────────────────
class Story {
  final String username;
  final String avatarColor;
  final String? imageUrl;
  final bool isOwn;
  Story({required this.username, required this.avatarColor, this.imageUrl, this.isOwn = false});
}

class Post {
  final String username;
  final String handle;
  final String avatarColor;
  final String content;
  final String? imageUrl;
  final int likes;
  final int comments;
  final int reposts;
  final String timeAgo;
  bool isLiked;
  bool isBookmarked;

  Post({
    required this.username,
    required this.handle,
    required this.avatarColor,
    required this.content,
    this.imageUrl,
    required this.likes,
    required this.comments,
    required this.reposts,
    required this.timeAgo,
    this.isLiked = false,
    this.isBookmarked = false,
  });
}

// ─── MAIN SCREEN (Bottom Nav) ──────────────────────────────────
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    ExploreScreen(),
    NotificationsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE91E8C).withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
        border: Border(
          top: BorderSide(color: const Color(0xFFFCE4EC), width: 1),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(icon: Icons.home_rounded, label: 'Home', index: 0, selectedIndex: _selectedIndex, onTap: (i) => setState(() => _selectedIndex = i)),
              _NavItem(icon: Icons.explore_rounded, label: 'Explore', index: 1, selectedIndex: _selectedIndex, onTap: (i) => setState(() => _selectedIndex = i)),
              _NavItem(icon: Icons.favorite_rounded, label: 'Activity', index: 2, selectedIndex: _selectedIndex, onTap: (i) => setState(() => _selectedIndex = i)),
              _NavItem(icon: Icons.person_rounded, label: 'Profile', index: 3, selectedIndex: _selectedIndex, onTap: (i) => setState(() => _selectedIndex = i)),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = index == selectedIndex;
    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFCE4EC) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFFE91E8C) : const Color(0xFFBDBDBD),
              size: 24,
            ),
            if (isSelected)
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFFE91E8C),
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ─── HOME SCREEN ───────────────────────────────────────────────
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Story> _stories = [
    Story(username: 'You', avatarColor: 'self', isOwn: true),
    Story(username: 'sofia_g', avatarColor: '#F48FB1', imageUrl: 'https://images.unsplash.com/photo-1524502397800-2eeaad7c3fe5?w=100&q=80'),
    Story(username: 'luna.x', avatarColor: '#CE93D8', imageUrl: 'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=100&q=80'),
    Story(username: 'mia.bel', avatarColor: '#80DEEA', imageUrl: 'https://images.unsplash.com/photo-1488716820095-cbe80883c496?w=100&q=80'),
    Story(username: 'rose_p', avatarColor: '#FFAB91', imageUrl: 'https://images.unsplash.com/photo-1502823403499-6ccfcf4fb453?w=100&q=80'),
    Story(username: 'aura__', avatarColor: '#A5D6A7', imageUrl: 'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=100&q=80'),
    Story(username: 'iris.k', avatarColor: '#FFF176', imageUrl: 'https://images.unsplash.com/photo-1487222477894-8943e31ef7b2?w=100&q=80'),
  ];

  final List<Post> _posts = [
    Post(
      username: 'Sofia Grace',
      handle: '@sofia_g',
      avatarColor: '#F48FB1',
      content: '✨ manifesting my dream life one day at a time 🌸 feeling so grateful for all the good things coming my way!',
      imageUrl: 'https://images.unsplash.com/photo-1490750967868-88df5691cc2a?w=600&q=80',
      likes: 2847,
      comments: 134,
      reposts: 56,
      timeAgo: '2m',
      isLiked: true,
    ),
    Post(
      username: 'Luna Estrella',
      handle: '@luna.x',
      avatarColor: '#CE93D8',
      content: 'morning matcha + good vibes only 🍵💜 reminder that you are doing amazing sweetie',
      imageUrl: 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=600&q=80',
      likes: 1523,
      comments: 89,
      reposts: 34,
      timeAgo: '15m',
    ),
    Post(
      username: 'Mia Belle',
      handle: '@mia.bel',
      avatarColor: '#80DEEA',
      content: 'just dropped my new mood board for spring 🌷🌸🌺 link in bio babe!! the aesthetic is giving everything',
      imageUrl: 'https://images.unsplash.com/photo-1487530811015-780780169e89?w=600&q=80',
      likes: 4201,
      comments: 267,
      reposts: 189,
      timeAgo: '1h',
    ),
    Post(
      username: 'Rose Petal',
      handle: '@rose_p',
      avatarColor: '#FFAB91',
      content: 'hot girl walk + podcast episode + iced coffee = the holy trinity 🎧👟☕ who else is living this life rn',
      imageUrl: 'https://images.unsplash.com/photo-1485182708500-e8f1f318ba72?w=600&q=80',
      likes: 987,
      comments: 45,
      reposts: 12,
      timeAgo: '2h',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FC),
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(child: _buildStoriesRow()),
          SliverToBoxAdapter(
            child: Divider(color: const Color(0xFFFCE4EC), thickness: 1),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) => _PostCard(post: _posts[index], onLike: () {
                setState(() {
                  _posts[index].isLiked = !_posts[index].isLiked;
                });
              }),
              childCount: _posts.length,
            ),
          ),
        ],
      ),
      floatingActionButton: _buildFAB(),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      backgroundColor: const Color(0xFFFFF8FC),
      floating: true,
      elevation: 0,
      title: Row(
        children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Color(0xFFE91E8C), Color(0xFFAB47BC)],
            ).createShader(bounds),
            child: const Text(
              'blossom',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontStyle: FontStyle.italic,
                letterSpacing: -0.5,
              ),
            ),
          ),
          const Text(' 🌸', style: TextStyle(fontSize: 20)),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search_rounded, color: Color(0xFFE91E8C)),
          onPressed: () {},
        ),
        Stack(
          children: [
            IconButton(
              icon: const Icon(Icons.chat_bubble_outline_rounded, color: Color(0xFFE91E8C)),
              onPressed: () {},
            ),
            Positioned(
              top: 8, right: 8,
              child: Container(
                width: 8, height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFFE91E8C),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStoriesRow() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: _stories.length,
        itemBuilder: (context, index) {
          final story = _stories[index];
          return _StoryBubble(story: story);
        },
      ),
    );
  }

  Widget _buildFAB() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE91E8C), Color(0xFFAB47BC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE91E8C).withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: FloatingActionButton(
        backgroundColor: Colors.transparent,
        elevation: 0,
        onPressed: () {},
        child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
      ),
    );
  }
}

// ─── STORY BUBBLE ──────────────────────────────────────────────
class _StoryBubble extends StatelessWidget {
  final Story story;
  const _StoryBubble({required this.story});

  Color _parseColor(String hex) {
    return Color(int.parse(hex.replaceFirst('#', '0xFF')));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              gradient: story.isOwn
                  ? null
                  : const LinearGradient(
                colors: [Color(0xFFE91E8C), Color(0xFFAB47BC), Color(0xFFFF8A65)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8FC),
                borderRadius: BorderRadius.circular(22),
              ),
              child: CircleAvatar(
                radius: 26,
                backgroundColor: story.isOwn
                    ? const Color(0xFFFCE4EC)
                    : _parseColor(story.avatarColor),
                backgroundImage: (!story.isOwn && story.imageUrl != null)
                    ? NetworkImage(story.imageUrl!)
                    : null,
                child: story.isOwn
                    ? const Icon(Icons.add, color: Color(0xFFE91E8C), size: 22)
                    : (story.imageUrl == null)
                    ? Text(
                  story.username[0].toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                )
                    : null,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            story.isOwn ? 'Your story' : story.username,
            style: TextStyle(
              fontSize: 10,
              color: story.isOwn ? const Color(0xFFE91E8C) : const Color(0xFF757575),
              fontWeight: story.isOwn ? FontWeight.w600 : FontWeight.normal,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// ─── POST CARD ─────────────────────────────────────────────────
class _PostCard extends StatelessWidget {
  final Post post;
  final VoidCallback onLike;

  const _PostCard({required this.post, required this.onLike});

  Color _parseColor(String hex) {
    return Color(int.parse(hex.replaceFirst('#', '0xFF')));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Color(0xFFFCE4EC), width: 1),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: _parseColor(post.avatarColor),
                  child: Text(
                    post.username[0],
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            post.username,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF212121)),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.verified_rounded, color: Color(0xFFE91E8C), size: 14),
                        ],
                      ),
                      Text(
                        '${post.handle} · ${post.timeAgo}',
                        style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_horiz, color: Color(0xFF9E9E9E)),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Content
            Text(
              post.content,
              style: const TextStyle(fontSize: 14, color: Color(0xFF424242), height: 1.5),
            ),

            // Post image
            if (post.imageUrl != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  post.imageUrl!,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFCE4EC),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: CircularProgressIndicator(color: Color(0xFFE91E8C), strokeWidth: 2),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFCE4EC),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Center(child: Icon(Icons.image_rounded, color: Color(0xFFE91E8C), size: 40)),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 12),

            // Action buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _ActionButton(
                  icon: post.isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  count: post.isLiked ? post.likes + 1 : post.likes,
                  color: post.isLiked ? const Color(0xFFE91E8C) : const Color(0xFF9E9E9E),
                  onTap: onLike,
                ),
                _ActionButton(
                  icon: Icons.chat_bubble_outline_rounded,
                  count: post.comments,
                  color: const Color(0xFF9E9E9E),
                  onTap: () {},
                ),
                _ActionButton(
                  icon: Icons.repeat_rounded,
                  count: post.reposts,
                  color: const Color(0xFF9E9E9E),
                  onTap: () {},
                ),
                _ActionButton(
                  icon: post.isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                  count: null,
                  color: post.isBookmarked ? const Color(0xFFAB47BC) : const Color(0xFF9E9E9E),
                  onTap: () {},
                ),
                _ActionButton(
                  icon: Icons.ios_share_rounded,
                  count: null,
                  color: const Color(0xFF9E9E9E),
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final int? count;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, this.count, required this.color, required this.onTap});

  String _formatCount(int n) {
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}k';
    return n.toString();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          if (count != null) ...[
            const SizedBox(width: 4),
            Text(_formatCount(count!), style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w500)),
          ],
        ],
      ),
    );
  }
}

// ─── EXPLORE SCREEN ────────────────────────────────────────────
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> trends = [
      {'tag': '#GirlThatEverything', 'posts': '124K posts', 'emoji': '✨'},
      {'tag': '#SoftLifeSzn', 'posts': '89K posts', 'emoji': '🌸'},
      {'tag': '#PinkAesthetic', 'posts': '234K posts', 'emoji': '🩷'},
      {'tag': '#ManifestingMyEra', 'posts': '56K posts', 'emoji': '🌙'},
      {'tag': '#CoquetteVibes', 'posts': '178K posts', 'emoji': '🎀'},
      {'tag': '#HotGirlWalk', 'posts': '92K posts', 'emoji': '👟'},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8FC),
        elevation: 0,
        title: Container(
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFFCE4EC),
            borderRadius: BorderRadius.circular(21),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: 'search blossom... 🔍',
              hintStyle: TextStyle(color: Color(0xFFE91E8C), fontSize: 14),
              border: InputBorder.none,
              prefixIcon: Icon(Icons.search_rounded, color: Color(0xFFE91E8C)),
              contentPadding: EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Trending for you 💅', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF212121))),
            const SizedBox(height: 16),
            ...trends.asMap().entries.map((entry) {
              final i = entry.key;
              final trend = entry.value;
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFFCE4EC)),
                  boxShadow: [
                    BoxShadow(color: const Color(0xFFE91E8C).withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2)),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36, height: 36,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [const Color(0xFFE91E8C).withOpacity(0.15), const Color(0xFFAB47BC).withOpacity(0.15)],
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(child: Text(trend['emoji'], style: const TextStyle(fontSize: 18))),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(trend['tag'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFFE91E8C))),
                          Text(trend['posts'], style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
                        ],
                      ),
                    ),
                    Text('#${i + 1}', style: const TextStyle(color: Color(0xFFCE93D8), fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

// ─── NOTIFICATIONS SCREEN ──────────────────────────────────────
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notifications = [
      {'icon': Icons.favorite_rounded, 'color': '#E91E8C', 'text': 'sofia_g and 47 others liked your post', 'time': '2m', 'avatar': '#F48FB1'},
      {'icon': Icons.person_add_rounded, 'color': '#AB47BC', 'text': 'luna.x started following you ✨', 'time': '10m', 'avatar': '#CE93D8'},
      {'icon': Icons.chat_bubble_rounded, 'color': '#E91E8C', 'text': 'mia.bel replied: "omg yasss bestie!!"', 'time': '25m', 'avatar': '#80DEEA'},
      {'icon': Icons.repeat_rounded, 'color': '#26C6DA', 'text': 'rose_p reposted your thread 🌸', 'time': '1h', 'avatar': '#FFAB91'},
      {'icon': Icons.favorite_rounded, 'color': '#E91E8C', 'text': 'aura__ liked your reply', 'time': '2h', 'avatar': '#A5D6A7'},
    ];

    Color parseColor(String hex) => Color(int.parse(hex.replaceFirst('#', '0xFF')));

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF8FC),
        elevation: 0,
        title: const Text('Activity 🩷', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF212121), fontSize: 22)),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final notif = notifications[index];
          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFFCE4EC)),
            ),
            child: Row(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: parseColor(notif['avatar']),
                      child: Text(
                        (notif['text'] as String)[0].toUpperCase(),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Positioned(
                      bottom: 0, right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                        child: Icon(notif['icon'] as IconData, color: parseColor(notif['color']), size: 12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(notif['text'], style: const TextStyle(fontSize: 13, color: Color(0xFF424242)), maxLines: 2),
                      const SizedBox(height: 2),
                      Text(notif['time'], style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E))),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ─── PROFILE SCREEN ────────────────────────────────────────────
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FC),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 160,
            pinned: true,
            backgroundColor: const Color(0xFFFFF8FC),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFF8BBD0), Color(0xFFE1BEE7), Color(0xFFBBDEFB)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(
                  child: Text('🌸✨🎀', style: TextStyle(fontSize: 40)),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings_rounded, color: Color(0xFFE91E8C)),
                onPressed: () {},
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFE91E8C), Color(0xFFAB47BC)],
                          ),
                          borderRadius: BorderRadius.circular(36),
                        ),
                        child: const CircleAvatar(
                          radius: 34,
                          backgroundColor: Color(0xFFF8BBD0),
                          child: Text('Y', style: TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const Spacer(),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFFE91E8C)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          foregroundColor: const Color(0xFFE91E8C),
                        ),
                        child: const Text('Edit profile'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text('your name 🌸', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF212121))),
                  const Text('@yourusername', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 14)),
                  const SizedBox(height: 8),
                  const Text('living my soft era ✨ | matcha girlie ☕ | manifesting everything 🌙', style: TextStyle(color: Color(0xFF424242), fontSize: 14, height: 1.4)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _StatChip(count: '1.2K', label: 'Following'),
                      const SizedBox(width: 24),
                      _StatChip(count: '8.9K', label: 'Followers'),
                      const SizedBox(width: 24),
                      _StatChip(count: '234', label: 'Posts'),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(color: Color(0xFFFCE4EC)),
                  const SizedBox(height: 8),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 4,
                      mainAxisSpacing: 4,
                    ),
                    itemCount: 9,
                    itemBuilder: (context, index) {
                      final List<String> gridImages = [
                        'https://images.unsplash.com/photo-1490750967868-88df5691cc2a?w=300&q=80',
                        'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=300&q=80',
                        'https://images.unsplash.com/photo-1487530811015-780780169e89?w=300&q=80',
                        'https://images.unsplash.com/photo-1485182708500-e8f1f318ba72?w=300&q=80',
                        'https://images.unsplash.com/photo-1510812431401-41d2bd2722f3?w=300&q=80',
                        'https://images.unsplash.com/photo-1522057471791-a95470c4cc4a?w=300&q=80',
                        'https://images.unsplash.com/photo-1526045612212-70caf35c14df?w=300&q=80',
                        'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=300&q=80',
                        'https://images.unsplash.com/photo-1471879832106-c7ab9e0cee23?w=300&q=80',
                      ];
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          gridImages[index],
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              color: const Color(0xFFFCE4EC),
                              child: const Center(
                                child: SizedBox(
                                  width: 16, height: 16,
                                  child: CircularProgressIndicator(color: Color(0xFFE91E8C), strokeWidth: 1.5),
                                ),
                              ),
                            );
                          },
                          errorBuilder: (_, __, ___) => Container(
                            color: const Color(0xFFFCE4EC),
                            child: const Center(child: Icon(Icons.image_rounded, color: Color(0xFFE91E8C), size: 24)),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String count;
  final String label;
  const _StatChip({required this.count, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(count, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF212121))),
        Text(label, style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
      ],
    );
  }
}