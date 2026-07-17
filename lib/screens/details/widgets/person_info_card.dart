import 'package:flutter/material.dart';

import '../../../data/models/person_model.dart';

class PersonInfoCard extends StatelessWidget {
  final PersonModel person;

  const PersonInfoCard({
    super.key,
    required this.person,
  });

  Widget row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: <Widget>[
            row("الاسم", person.fullName),
            row("الرقم القومي", person.nationalId),
            row("الهاتف", person.phone),
            row("العنوان", person.address),
            row("النوع", person.gender),
          ],
        ),
      ),
    );
  }
}
