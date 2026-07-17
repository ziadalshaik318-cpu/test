import 'package:flutter/material.dart';
import '../../../models/person_model.dart';

class EducationCard extends StatelessWidget {
  final PersonModel person;

  const EducationCard({
    super.key,
    required this.person,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.school),
            title: Text(person.school),
          ),
          ListTile(
            leading: const Icon(Icons.cast_for_education),
            title: Text(person.college),
          ),
          ListTile(
            leading: const Icon(Icons.menu_book),
            title: Text(person.educationLevel),
          ),
        ],
      ),
    );
  }
}
