import 'package:flutter/material.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 15,
      runSpacing: 15,
      children: [
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.person_add),
          label: const Text("Add"),
        ),
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.search),
          label: const Text("Search"),
        ),
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.print),
          label: const Text("Print"),
        ),
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.picture_as_pdf),
          label: const Text("Reports"),
        ),
      ],
    );
  }
}
