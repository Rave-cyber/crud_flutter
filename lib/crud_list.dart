import 'package:flutter/material.dart';
import 'edit_item_dialog.dart';

class CrudList extends StatelessWidget {
  final List<String> items;
  final Function(int index) onDelete;
  final Function(int index, String newValue) onEdit;

  const CrudList({
    super.key,
    required this.items,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            title: Text(items[index]),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => EditItemDialog(
                        initialValue: items[index],
                        onSave: (newValue) {
                          onEdit(index, newValue);
                        },
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => onDelete(index),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
