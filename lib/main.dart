import 'package:crud/add_item_dialog.dart';
import 'package:crud/crud_list.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const CrudApp());
}

class CrudApp extends StatelessWidget {
  const CrudApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: CrudHome());
  }
}

class CrudHome extends StatelessWidget {
  CrudHome({super.key});

  // Static data for demonstration
  final List<String> items = ["Apple", "Banana", "Orange"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Stateless CRUD Demo")),
      body: CrudList(
        items: items,
        onDelete: (index) {
          items.removeAt(index);
          (context as Element).reassemble(); // force rebuild (demo only)
        },
        onEdit: (index, newValue) {
          items[index] = newValue;
          (context as Element).reassemble(); // force rebuild
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AddItemDialog(
              onAdd: (value) {
                items.add(value);
                (context as Element).reassemble(); // force rebuild
              },
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
