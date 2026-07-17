import 'package:flutter/material.dart';
import '../../../models/person_model.dart';

class GuardianCard extends StatelessWidget {
  final PersonModel person;

  const GuardianCard({
    super.key,
    required this.person,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.family_restroom),
        title: Text(person.guardianName),
        subtitle: Text(person.guardianPhone),
      ),
    );
  }
}
