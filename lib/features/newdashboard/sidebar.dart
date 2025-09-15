import 'package:flutter/material.dart';
import 'package:monitor/features/app_usage/app_usage_screen.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      color: Colors.blueGrey[900],
      child: Column(
        children: [
          const SizedBox(height: 40),
          const Text(
            'App Name',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          const SidebarItem(icon: Icons.dashboard, label: 'Dashboard', selected: true),
          SidebarItem(
            icon: Icons.bar_chart,
            label: 'History',
            onTap: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(builder: (_) => const AppUsageScreen()),
              // );
            },
          ),
          const SidebarItem(icon: Icons.settings, label: 'Settings'),
        ],
      ),
    );
  }
}


class SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback? onTap; // <-- Add this

  const SidebarItem({
    required this.icon,
    required this.label,
    this.selected = false,
    this.onTap, // <-- Add this
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: selected ? Colors.blueGrey[700] : Colors.transparent,
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(label, style: const TextStyle(color: Colors.white)),
        onTap: onTap, // <-- Use this
      ),
    );
  }
}
