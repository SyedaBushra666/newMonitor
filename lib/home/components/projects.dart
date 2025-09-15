import 'package:flutter/material.dart';

class ProjectSection extends StatelessWidget {
  final List<Map<String, dynamic>> recentProjects = [
    {"name": "Project Alpha", "hours": 12},
    {"name": "Project Beta", "hours": 8},
    {"name": "Project Gamma", "hours": 5},
  ];

  final List<String> allProjects = [
    "Project Alpha",
    "Project Beta",
    "Project Gamma",
  ];

  final String? selectedProject = null;

  ProjectSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Select Project
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 8, // reduced height
            ),
          ),
          style: const TextStyle(fontSize: 14), // smaller text
          hint: const Text("Select a project", style: TextStyle(fontSize: 14)),
          value: selectedProject,
          items: allProjects.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value, style: const TextStyle(fontSize: 14)),
            );
          }).toList(),
          onChanged: (value) {
            // later handle with provider
          },
        ),

        const SizedBox(height: 16),

        /// Recently Worked On
        const Text(
          "Recently Worked On",
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...recentProjects.map((project) {
          return Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey.shade300, width: 0.6),
              ),
            ),
            child: ListTile(
              dense: true, // reduce height
              minVerticalPadding: 0,
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
              leading: const Icon(Icons.folder_open, color: Colors.blue, size: 20),
              title: Text(
                project["name"],
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              trailing: Text(
                "${project["hours"]} hrs",
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ),
          );
        }),
      ],
    );
  }
}
