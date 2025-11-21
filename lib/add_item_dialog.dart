import 'package:flutter/material.dart';

class AddItemDialog extends StatelessWidget {
  final Function(String value) onAdd;

  AddItemDialog({super.key, required this.onAdd});

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Add Item"),
      content: TextField(
        controller: controller,
        decoration: const InputDecoration(labelText: "Item name"),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () {
            onAdd(controller.text);
            Navigator.pop(context);
          },
          child: const Text("Add"),
        ),
      ],
    );
  }
}
