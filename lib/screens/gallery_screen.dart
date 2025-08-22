import 'package:flutter/material.dart';
import 'project_detail_screen.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  final List<Map<String, String>> projects = const [
    {
      "title": "Geometric Harmony",
      "author": "Studio Archiform",
      "image":
          "https://i.pinimg.com/1200x/12/a4/f3/12a4f3ccc0dfd5d667d284658a2b6cc8.jpg",
      "category": "Design",
      "description": "A creative exploration of geometric forms in modern design."
    },
    {
      "title": "Minimal Interior",
      "author": "Design Collective",
      "image":
          "https://i.pinimg.com/1200x/96/1d/89/961d89f250ecf1e0dae8cde791ba5b0a.jpg",
      "category": "Interior",
      "description": "A cozy and minimalist interior designed for urban living."
    },
    {
      "title": "Light & Shadow",
      "author": "Elena Cortez",
      "image":
          "https://i.pinimg.com/736x/7f/a6/b8/7fa6b8e94ba73622ab1b8948431960b1.jpg",
      "category": "Photography",
      "description": "Capturing the perfect interplay of light and shadow."
    },
    {
      "title": "Urban Perspectives",
      "author": "Metro Architects",
      "image":
          "https://i.pinimg.com/736x/6c/31/70/6c3170d4c3e8f1c376953b12ebea5823.jpg",
      "category": "Architecture",
      "description": "Innovative urban architecture blending form and function."
    },
    {
      "title": "Creative Workspace",
      "author": "Studio Loft",
      "image":
          "https://images.unsplash.com/photo-1524758631624-e2822e304c36?w=600",
      "category": "Design",
      "description": "A modern workspace designed to boost creativity."
    },
    {
      "title": "Cozy Living Room",
      "author": "Home Interiors",
      "image":
          "https://i.pinimg.com/1200x/12/68/d9/1268d98e86b7dba8516b4bee2245e3c2.jpg",
      "category": "Interior",
      "description": "A warm and inviting living room with natural textures."
    },
    {
      "title": "Sunset Photography",
      "author": "Anna Lee",
      "image":
          "https://i.pinimg.com/736x/d9/5b/d0/d95bd0ccd5d5689153be339387316b20.jpg",
      "category": "Photography",
      "description": "Golden hour captured in a serene landscape photo."
    },
    {
      "title": "Modern Skyscraper",
      "author": "Skyline Architects",
      "image":
          "https://i.pinimg.com/1200x/23/6b/71/236b71aa60e4a85c6340835ba58166ff.jpg",
      "category": "Architecture",
      "description": "A sleek skyscraper redefining the city skyline."
    },
    {
      "title": "Abstract Shapes",
      "author": "Artisan Studio",
      "image":
          "https://i.pinimg.com/736x/81/7a/82/817a8284427d278aebbe6685c4680ff2.jpg",
      "category": "Design",
      "description": "A visual journey into abstract geometric forms."
    },
    {
      "title": "Vintage Bedroom",
      "author": "Classic Interiors",
      "image":
          "https://i.pinimg.com/1200x/f1/5a/1a/f15a1a0b12b31c15b6851a9f52f7fa0d.jpg",
      "category": "Interior",
      "description": "Classic interior design with a vintage touch."
    },
    {
      "title": "Street Life",
      "author": "Marcus Kane",
      "image":
          "https://i.pinimg.com/736x/fe/a8/52/fea852c59eccbbdc330b520971cbbef8.jpg",
      "category": "Photography",
      "description": "Dynamic moments of city street life captured beautifully."
    },
    {
      "title": "Futuristic Tower",
      "author": "Neo Build",
      "image":
          "https://i.pinimg.com/1200x/ef/6c/09/ef6c097f896a3051a66ec549a352afb5.jpg",
      "category": "Architecture",
      "description": "A futuristic tower representing innovation in design."
    },
  ];

  final List<String> categories = ["All", "Design", "Interior", "Photography", "Architecture"];
  String selectedCategory = "All";
  String searchQuery = ""; // For search text

  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Filter projects by category and search
    final filteredProjects = projects.where((p) {
      final matchesCategory =
          selectedCategory == "All" || p["category"] == selectedCategory;
      final matchesSearch = searchQuery.isEmpty ||
          p["title"]!.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Galleria",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search Box with X button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Search projects...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() {
                            searchQuery = "";
                            _searchController.clear();
                          });
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.grey[200],
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),

          // Categories with Icons
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = category == selectedCategory;

                IconData categoryIcon;
                switch (category) {
                  case "Design":
                    categoryIcon = Icons.brush;
                    break;
                  case "Interior":
                    categoryIcon = Icons.chair;
                    break;
                  case "Photography":
                    categoryIcon = Icons.camera_alt;
                    break;
                  case "Architecture":
                    categoryIcon = Icons.location_city;
                    break;
                  default:
                    categoryIcon = Icons.category;
                }

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCategory = category;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.blue : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          categoryIcon,
                          size: 18,
                          color: isSelected ? Colors.white : Colors.grey[700],
                        ),
                        const SizedBox(width: 6),
                        Text(
                          category,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.grey[700],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Projects Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.65,
              ),
              itemCount: filteredProjects.length,
              itemBuilder: (context, index) {
                final project = filteredProjects[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProjectDetailScreen(project: project),
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            project["image"]!,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        project["title"]!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        project["author"]!,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
