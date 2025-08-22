import 'package:flutter/material.dart';
import '../../widgets/material_chip.dart';

class ProjectDetailScreen extends StatefulWidget {
  final Map<String, String> project;
  const ProjectDetailScreen({super.key, required this.project});

  @override
  State<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  bool isBookmarked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            icon: Icon(
              isBookmarked ? Icons.bookmark : Icons.bookmark_outline,
              color: isBookmarked ? Colors.blue : Colors.black,
            ),
            onPressed: () {
              setState(() {
                isBookmarked = !isBookmarked;
              });
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Image Card
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(widget.project["image"]!, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 20),

          // Title & Author
          Text(
            widget.project["title"]!,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "${widget.project["author"]} • Berlin, Germany",
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 20),

          // Project Details
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _DetailItem(icon: Icons.location_on, label: "Berlin, Germany"),
              _DetailItem(icon: Icons.calendar_today, label: "2023"),
              _DetailItem(icon: Icons.category, label: "Residential"),
            ],
          ),
          const SizedBox(height: 24),

          // Description Section
          const Text(
            "Overview",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 6),
          Text(
            widget.project["description"] ?? "No description available.",
            style: const TextStyle(height: 1.5, fontSize: 16),
          ),
          const SizedBox(height: 16),
          const Text(
            "Features",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 6),
          const Text(
            "- Modern design\n- Sustainable materials\n- Spacious interiors",
            style: TextStyle(height: 1.5, fontSize: 16),
          ),
          const SizedBox(height: 24),

          // Topics / Tags
          const Text(
            "Topics",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              MaterialChip("Architecture", Colors.blueGrey),
              MaterialChip("Modern", Colors.green),
              MaterialChip("Sustainable", Colors.brown),
            ],
          ),
          const SizedBox(height: 24),

          // Materials Section
          const Text(
            "Materials",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _ColoredMaterialChip("Concrete", Colors.grey),
              _ColoredMaterialChip("Steel", Colors.black),
              _ColoredMaterialChip("Wood", Colors.brown),
              _ColoredMaterialChip("Glass", Colors.blueGrey),
            ],
          ),
        ],
      ),
    );
  }
}

// Detail item widget
class _DetailItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _DetailItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey[700]),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}

// Custom chip with bigger color circle above
class _ColoredMaterialChip extends StatelessWidget {
  final String label;
  final Color color;
  const _ColoredMaterialChip(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(height: 6),
        MaterialChip(label, color),
      ],
    );
  }
}
