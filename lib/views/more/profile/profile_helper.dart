import 'package:flutter/material.dart';

Widget profileCard({
  required String title,
  required IconData icon,
  required Widget content,
  required VoidCallback onEdit,
}) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.purple),
              const SizedBox(width: 8),
              Expanded(
                child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              ),
              IconButton(onPressed: onEdit, icon: const Icon(Icons.edit, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 8),
          content,
        ],
      ),
    ),
  );
}
