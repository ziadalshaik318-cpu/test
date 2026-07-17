import 'package:flutter/material.dart';
import '../../../models/person_model.dart';

class PersonStatusCard extends StatelessWidget {
  final PersonModel person;

  const PersonStatusCard({
    super.key,
    required this.person,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(
          person.graduated ? Icons.school : Icons.access_time,
          color: person.graduated ? Colors.green : Colors.orange,
        ),
        title: Text(
          person.graduated ? "متخرج" : "مازال يدرس",
        ),
      ),
    );
  }
}
