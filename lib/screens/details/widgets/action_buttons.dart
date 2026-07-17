import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onArchive;
  final VoidCallback onPrint;

  const ActionButtons({
    super.key,
    required this.onEdit,
    required this.onDelete,
    required this.onArchive,
    required this.onPrint,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        FilledButton.icon(
          onPressed: onEdit,
          icon: const Icon(Icons.edit),
          label: const Text("تعديل"),
        ),
        FilledButton.icon(
          onPressed: onArchive,
          icon: const Icon(Icons.archive),
          label: const Text("أرشفة"),
        ),
        FilledButton.icon(
          onPressed: onPrint,
          icon: const Icon(Icons.print),
          label: const Text("طباعة"),
        ),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: Colors.red,
          ),
          onPressed: onDelete,
          icon: const Icon(Icons.delete),
          label: const Text("حذف"),
        ),
      ],
    );
  }
}
