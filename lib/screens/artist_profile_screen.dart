import 'package:flutter/material.dart';
import '../../widgets/stat_item.dart';

class ArtistProfileScreen extends StatefulWidget {
  const ArtistProfileScreen({super.key});

  @override
  State<ArtistProfileScreen> createState() => _ArtistProfileScreenState();
}

class _ArtistProfileScreenState extends State<ArtistProfileScreen>
    with SingleTickerProviderStateMixin {
  bool isFollowing = false;
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  final List<Map<String, String>> pictures = [
    {
      "image":
          "https://i.pinimg.com/1200x/32/ee/1a/32ee1aa515b23a4c1a6050d06bafa6bb.jpg",
      "title": "Sunset View",
      "description": "A beautiful sunset at the beach."
    },
    {
      "image":
          "https://i.pinimg.com/1200x/d5/c1/0e/d5c10eda7354c5c2747a5a2af4ae2c56.jpg",
      "title": "Mountain Hike",
      "description": "Adventuring in the mountains."
    },
    {
      "image":
          "https://i.pinimg.com/1200x/70/dc/81/70dc811f6a8185f1545785ae42721331.jpg",
      "title": "City Lights",
      "description": "Night view of the city skyline."
    },
    {
      "image":
          "https://i.pinimg.com/736x/22/d4/1a/22d41a99c82f7788300f270812c74a87.jpg",
      "title": "Forest Trail",
      "description": "Morning walk through the forest."
    },
  ];

  int selectedCategoryIndex = 0;
  final List<String> categories = ["All", "Newest", "Oldest"];

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 200));
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleFollow() {
    setState(() {
      isFollowing = !isFollowing;
    });
    _controller.forward().then((_) => _controller.reverse());
  }

  List<Map<String, String>> getFilteredPictures() {
    List<Map<String, String>> filtered = List.from(pictures);
    if (selectedCategoryIndex == 1) {
      // Newest
      filtered = filtered.reversed.toList();
    } else if (selectedCategoryIndex == 2) {
      // Oldest
      // Already in original order
    }
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                "https://media.discordapp.net/attachments/1387351231545999463/1404852026931810476/528978511_747832667954878_966091237395331239_n.png?ex=68a88f68&is=68a73de8&hm=ac9f0c88661b918d7df29bd978e97412d71aadb2cfcaafee612c0087967d9a59&=&format=webp&quality=lossless&width=1215&height=810",
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Chatchawee Rajchaposri",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              "Student & Photographer",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 12),
            const Text(
              "Hi, I'm a new artist here.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                StatItem("4", "Projects"),
                SizedBox(width: 24),
                StatItem("1.5K", "Followers"),
                SizedBox(width: 24),
                StatItem("5", "Following"),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: GestureDetector(
                    onTap: _toggleFollow,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                      decoration: BoxDecoration(
                        color: isFollowing ? Colors.blue[600] : Colors.blue,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isFollowing ? Icons.check : Icons.person_add,
                            color: Colors.white,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            isFollowing ? "Following" : "Follow",
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.black,
                    side: const BorderSide(color: Colors.grey),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  ),
                  child: const Text("Message"),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Category Selector
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(categories.length, (index) {
                final isSelected = selectedCategoryIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCategoryIndex = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.blue : Colors.grey[200],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      categories[index],
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),
            Column(
              children: getFilteredPictures()
                  .map((pic) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: buildPictureCard(
                          pic["image"]!,
                          pic["title"]!,
                          pic["description"]!,
                        ),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPictureCard(String imageUrl, String title, String description) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            imageUrl,
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
