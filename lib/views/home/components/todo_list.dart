import 'package:flutter/material.dart';

class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  List<Map<String, dynamic>> todos = [
    {'title': 'Morning walk (30 min)', 'done': false},
    {'title': 'Log your lunch', 'done': false},
    {'title': 'Meditation', 'done': true},
  ];

  void _openEditSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        TextEditingController controller = TextEditingController();

        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 20,
            left: 16,
            right: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Edit To-Do List', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 12),
              ...todos.asMap().entries.map((entry) {
                int i = entry.key;
                var task = entry.value;
                return Row(
                  children: [
                    Checkbox(
                      value: task['done'],
                      onChanged: (val) => setState(() => todos[i]['done'] = val),
                    ),
                    Expanded(child: Text(task['title'])),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() => todos.removeAt(i));
                        Navigator.pop(context);
                        _openEditSheet();
                      },
                    ),
                  ],
                );
              }),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: const InputDecoration(labelText: 'New task'),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle, color: Colors.green),
                    onPressed: () {
                      if (controller.text.isNotEmpty) {
                        setState(() => todos.add({'title': controller.text, 'done': false}));
                        controller.clear();
                      }
                    },
                  )
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('To-Do List', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Column(
                  children: todos.map((task) {
                    return Row(
                      children: [
                        Checkbox(
                          value: task['done'],
                          onChanged: (val) => setState(() => task['done'] = val),
                        ),
                        Text(task['title']),
                      ],
                    );
                  }).toList(),
                )
              ],
            ),
          ),
          Positioned(
            right: 10,
            bottom: 10,
            child: FloatingActionButton.small(
              onPressed: _openEditSheet,
              backgroundColor: Colors.deepPurple,
              child: const Icon(Icons.edit, size: 20, color: Colors.white,),
            ),
          )
        ],
      ),
    );
  }
}