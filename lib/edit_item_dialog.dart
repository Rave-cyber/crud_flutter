import 'package:flutter/material.dart';

class EditItemDialog extends StatelessWidget {
  final String initialValue;
  final Function(String value) onSave;

  EditItemDialog({super.key, required this.initialValue, required this.onSave});

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController(
      text: initialValue,
    );

    return AlertDialog(
      title: const Text("Edit Item"),
      content: TextField(
        controller: controller,
        decoration: const InputDecoration(labelText: "New name"),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () {
            onSave(controller.text);
            Navigator.pop(context);
          },
          child: const Text("Save"),
        ),
      ],
    );
  }
}
