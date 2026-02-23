import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:video_player/video_player.dart';

// Your local project imports
// Make sure you have a 'models.dart' file with Post, User, and PostType definitions
// and a 'notifications_screen.dart' file with a NotificationsScreen widget.
import 'models.dart';
import 'notifications_screen.dart';

void main() {
  runApp(const SocialMediaApp());
}

class SocialMediaApp extends StatelessWidget {
  const SocialMediaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Social Media App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 1.0,
          titleTextStyle: TextStyle(
              color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
          iconTheme: IconThemeData(color: Colors.black),
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const AppShell(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// --- Main App Shell with Bottom Navigation ---
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    ReelsScreen(),
    SearchScreen(),
    NotificationsScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library),
            label: 'Reels',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).colorScheme.primary, // Using theme color
        unselectedItemColor: Colors.grey[600], // Slightly darker for better contrast
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed, // Ensures all items are visible
      ),
    );
  }
}

// --- Video Reel Data Model ---
class VideoReel {
  final String videoUrl;
  final String username;
  final String caption;
  final String profileImageUrl;

  const VideoReel({
    required this.videoUrl,
    required this.username,
    required this.caption,
    required this.profileImageUrl,
  });
}

// --- REELS SCREEN ---
class ReelsScreen extends StatefulWidget {
  const ReelsScreen({super.key});

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  // Mock data for video reels
  final List<VideoReel> _reels = const [
    VideoReel(
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      username: 'nature_lover',
      caption: 'A bee collecting nectar from a flower. #nature #bee',
      profileImageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704a',
    ),
    VideoReel(
      videoUrl: 'https://assets.mixkit.co/videos/preview/mixkit-waves-in-the-ocean-22393-large.mp4',
      username: 'ocean_explorer',
      caption: 'The calming waves of the ocean. #ocean #waves',
      profileImageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704b',
    ),
    VideoReel(
      videoUrl: 'https://assets.mixkit.co/videos/preview/mixkit-a-cat-in-a-farm-3729-large.mp4',
      username: 'cat_person',
      caption: 'Just a cat enjoying the farm life. #cat #farm',
      profileImageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704c',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: _reels.length,
        itemBuilder: (context, index) {
          return ReelPlayer(reel: _reels[index]);
        },
      ),
    );
  }
}

// --- IMPROVED REEL PLAYER WIDGET ---
class ReelPlayer extends StatefulWidget {
  final VideoReel reel;

  const ReelPlayer({super.key, required this.reel});

  @override
  State<ReelPlayer> createState() => _ReelPlayerState();
}

class _ReelPlayerState extends State<ReelPlayer> {
  late VideoPlayerController _controller;
  bool _isPlaying = false;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.reel.videoUrl))
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
        _isPlaying = true;
      });
    _controller.setLooping(true);
  }

  void _togglePlayPause() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
        _isPlaying = false;
      } else {
        _controller.play();
        _isPlaying = true;
      }
    });
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _togglePlayPause,
      child: Stack(
        fit: StackFit.expand,
        children: [
          _controller.value.isInitialized
              ? AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(_controller),
          )
              : const Center(child: CircularProgressIndicator(color: Colors.white)),
          if (!_isPlaying)
            const Center(
              child: Icon(
                Icons.play_arrow,
                color: Colors.white54,
                size: 80.0,
              ),
            ),
          // --- Updated Reel Details and Actions ---
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Left side: User and caption
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundImage: CachedNetworkImageProvider(widget.reel.profileImageUrl),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            widget.reel.username,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.reel.caption,
                        style: const TextStyle(color: Colors.white, fontSize: 14),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // Right side: Action buttons
                const SizedBox(width: 16),
                _buildActionButtons(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- NEW WIDGET FOR ACTION BUTTONS ---
  Widget _buildActionButtons() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Like Button
        IconButton(
          icon: Icon(
            _isLiked ? Icons.favorite : Icons.favorite_border,
            color: _isLiked ? Colors.red : Colors.white,
            size: 30,
          ),
          onPressed: _toggleLike,
        ),
        const Text("1.2K", style: TextStyle(color: Colors.white, fontSize: 12)),
        const SizedBox(height: 16),

        // Comment Button
        const Icon(FontAwesomeIcons.commentDots, color: Colors.white, size: 28),
        const SizedBox(height: 4),
        const Text("254", style: TextStyle(color: Colors.white, fontSize: 12)),
        const SizedBox(height: 20),

        // Share Button
        const Icon(FontAwesomeIcons.share, color: Colors.white, size: 28),
        const SizedBox(height: 4),
        const Text("123", style: TextStyle(color: Colors.white, fontSize: 12)),
        const SizedBox(height: 10),
      ],
    );
  }
}

// --- DATA MODEL FOR SUGGESTED USERS ---
class SuggestedUser {
  final String username;
  final String fullName;
  final String profileImageUrl;
  final bool isAdded;

  const SuggestedUser({
    required this.username,
    required this.fullName,
    required this.profileImageUrl,
    this.isAdded = false,
  });
}

// --- ADD USER SCREEN (UI-ONLY) ---
class AddUserScreen extends StatelessWidget {
  const AddUserScreen({super.key});

  final List<SuggestedUser> _suggestedUsers = const [
    SuggestedUser(username: 'tech_guru', fullName: 'Frank Miller', profileImageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704h'),
    SuggestedUser(username: 'art_lover', fullName: 'Grace Lee', profileImageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704i'),
    SuggestedUser(username: 'foodie_king', fullName: 'Henry Chen', profileImageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704j'),
    SuggestedUser(username: 'gamer_x', fullName: 'Ivy Walker', profileImageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704k'),
    SuggestedUser(username: 'music_fan', fullName: 'Jack Taylor', profileImageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704l'),
    SuggestedUser(username: 'travel_bug', fullName: 'Karen Hall', profileImageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704m'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Discover People')),
      body: ListView.builder(
        itemCount: _suggestedUsers.length,
        itemBuilder: (context, index) {
          return _SuggestedUserTile(user: _suggestedUsers[index]);
        },
      ),
    );
  }
}

// -- WIDGET FOR A SINGLE SUGGESTED USER TILE --
class _SuggestedUserTile extends StatelessWidget {
  final SuggestedUser user;
  const _SuggestedUserTile({required this.user});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 25,
        backgroundImage: CachedNetworkImageProvider(user.profileImageUrl),
      ),
      title: Text(user.username, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(user.fullName),
      trailing: OutlinedButton(
        onPressed: () { /* No action for UI-only */ },
        child: const Text('View'),
      ),
    );
  }
}


// --- Home Screen with Refresh Indicator ---
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Post> posts = const [
    Post(
      user: User(username: 'Alice', profileImageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704d'),
      type: PostType.image,
      text: 'Having a wonderful time exploring the mountains! The view is breathtaking. 🏔️ #nature #travel',
      imageUrl: 'https://picsum.photos/seed/picsum/600/400',
      likes: 128,
      comments: 23,
    ),
    Post(
      user: User(username: 'David', profileImageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704g'),
      type: PostType.video,
      text: 'Morning coffee and coding session. ☕💻 #developer #flutter',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      likes: 301,
      comments: 52,
    ),
    Post(
      user: User(username: 'Bob', profileImageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704e'),
      type: PostType.text,
      text: 'Just tried out a new recipe for homemade pizza. It was delicious! 🍕',
      likes: 74,
      comments: 12,
    ),
    Post(
      user: User(username: 'Charlie', profileImageUrl: 'https://i.pravatar.cc/150?u=a042581f4e29026704f'),
      type: PostType.image,
      text: 'My dog is the cutest. Look at him enjoying the park! 🐶',
      imageUrl: 'https://placedog.net/600/400',
      likes: 256,
      comments: 45,
    ),
  ];

  Future<void> _handleRefresh() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Feed has been updated!'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Facetagram'), // More branded title
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add_outlined),
            tooltip: 'Discover People',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddUserScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(FontAwesomeIcons.paperPlane), // Direct messages
            onPressed: () {},
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: ListView.builder(
          itemCount: posts.length,
          itemBuilder: (context, index) {
            final post = posts[index];
            // Consider creating a dedicated PostCard widget for cleanliness if not already done in models.dart
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10.0),
              elevation: 2.0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: PostCard(post: post),
            );
          },
        ),
      ),
    );
  }
}

// --- Profile Screen ---
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<String> userPosts = [
    'https://picsum.photos/seed/p1/300/300',
    'https://picsum.photos/seed/p2/300/300',
    'https://picsum.photos/seed/p3/300/300',
    'https://picsum.photos/seed/p4/300/300',
    'https://picsum.photos/seed/p5/300/300',
    'https://picsum.photos/seed/p6/300/300',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Profile'),
      ),
      backgroundColor: Colors.white,
      body: DefaultTabController(
        length: 2,
        child: NestedScrollView(
          headerSliverBuilder: (context, isScrolled) {
            return [
              SliverList(
                delegate: SliverChildListDelegate([
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      const CircleAvatar(
                        radius: 45,
                        backgroundImage: CachedNetworkImageProvider('https://i.pravatar.cc/150?u=a042581f4e29026704d'),
                      ),
                      _ProfileStat(count: userPosts.length.toString(), label: 'Posts'),
                      _ProfileStat(count: '1.2k', label: 'Followers'),
                      _ProfileStat(count: '320', label: 'Following'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Alice', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        SizedBox(height: 4),
                        Text(
                          'Digital Nomad | Flutter Developer 🚀\nExploring the world one widget at a time.',
                          style: TextStyle(height: 1.4),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ]),
              ),
            ];
          },
          body: GridView.builder(
            padding: const EdgeInsets.all(4.0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 4.0,
              mainAxisSpacing: 4.0,
            ),
            itemCount: userPosts.length,
            itemBuilder: (context, index) {
              return CachedNetworkImage(
                imageUrl: userPosts[index],
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(color: Colors.grey[300]),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              );
            },
          ),
        ),
      ),
    );
  }
}

// Helper widget for profile statistics
class _ProfileStat extends StatelessWidget {
  final String count;
  final String label;

  const _ProfileStat({required this.count, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(count, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey)),
      ],
    );
  }
}


// --- SEARCH SCREEN WITH A FUNCTIONAL SEARCH BAR ---
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<String> _searchResults = [];
  bool _isLoading = false;

  // Simulate a search operation
  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _searchResults = [];
      });
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Mock network call or database query
    Future.delayed(const Duration(seconds: 1), () {
      // Dummy data - in a real app, this would be the result of your search
      final List<String> dummyResults = [
        'profile_$query',
        '#${query}_hashtag',
        'post_about_$query',
        'user_${query}123',
      ];
      setState(() {
        _searchResults = dummyResults;
        _isLoading = false;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- Search Bar ---
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search for users, hashtags, etc.',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    _performSearch('');
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
              onSubmitted: _performSearch, // Perform search when user presses "done"
            ),
            const SizedBox(height: 20),

            // --- Search Results ---
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _searchResults.isEmpty
                  ? const Center(
                child: Text(
                  'Enter a term to search.',
                  style: TextStyle(color: Colors.grey),
                ),
              )
                  : ListView.builder(
                itemCount: _searchResults.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_searchResults[index]),
                    leading: const Icon(Icons.search_outlined),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// NOTE: The code below this line is assumed to exist in your 'models.dart' file.
// I have included it here for completeness so you can run the app directly.
// In a real project, this should be in a separate file.

class PostCard extends StatelessWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post Header
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: CachedNetworkImageProvider(post.user.profileImageUrl),
              ),
              const SizedBox(width: 10),
              Text(post.user.username, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          // Post Content
          Text(post.text),
          if (post.type == PostType.image && post.imageUrl != null) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: CachedNetworkImage(
                imageUrl: post.imageUrl!,
                placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
            )
          ],
          // In a real app, a video player would go here for PostType.video
          const SizedBox(height: 10),
          // Post Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.favorite_border, color: Colors.black54),
                  const SizedBox(width: 4),
                  Text('${post.likes}'),
                  const SizedBox(width: 20),
                  const Icon(Icons.comment_outlined, color: Colors.black54),
                  const SizedBox(width: 4),
                  Text('${post.comments}'),
                ],
              ),
              const Icon(Icons.share_outlined, color: Colors.black54),
            ],
          ),
        ],
      ),
    );
  }
}
