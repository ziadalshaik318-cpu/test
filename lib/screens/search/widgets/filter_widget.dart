import 'package:flutter/material.dart';

class FilterWidget extends StatelessWidget {
  final String selected;

  final ValueChanged<String> onChanged;

  const FilterWidget({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      value: selected,
      isExpanded: true,
      items: const [
        DropdownMenuItem(
          value: "All",
          child: Text("الكل"),
        ),
        DropdownMenuItem(
          value: "Primary",
          child: Text("ابتدائي"),
        ),
        DropdownMenuItem(
          value: "Preparatory",
          child: Text("إعدادي"),
        ),
        DropdownMenuItem(
          value: "Secondary",
          child: Text("ثانوي"),
        ),
        DropdownMenuItem(
          value: "University",
          child: Text("جامعة"),
        ),
      ],
      onChanged: (value) {
        if (value != null) {
          onChanged(value);
        }
      },
    );
  }
}
