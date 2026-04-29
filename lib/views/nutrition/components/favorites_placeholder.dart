import 'package:flutter/material.dart';

class FavoritesSection extends StatelessWidget {
  const FavoritesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = [
      {"name": "Avocado Toast", "rating": 5},
      {"name": "Chicken Bowl", "rating": 4},
      {"name": "Fruit Smoothie", "rating": 3},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Favorite Meals",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 12),
                Column(
                  children: favorites.map((meal) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.favorite, color: Colors.purple),
                      title: Text(meal['name']! as String),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(5, (i) {
                          return Icon(Icons.star,
                              size: 20,
                              color: i < (meal['rating']! as int)
                                  ? Colors.orange
                                  : Colors.grey[300]);
                        }),
                      ),
                    );
                  }).toList(),
                )
              ],
            ),
          ),
        ),

        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.only(right: 24.0),
            child: FloatingActionButton.small(
              backgroundColor: Colors.purple,
              child: const Icon(Icons.edit, color: Colors.white),
              onPressed: () => _showEditBottomSheet(context),
            ),
          ),
        )
      ],
    );
  }


  void _showEditBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.add),
                title: const Text('Add Favorite'),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Implement add favorite logic
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete),
                title: const Text('Delete Favorite'),
                onTap: () {
                  Navigator.pop(context);
                  // TODO: Implement delete favorite logic
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
