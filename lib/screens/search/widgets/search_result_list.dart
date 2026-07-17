import 'package:flutter/material.dart';

import '../../../models/person_model.dart';
import 'person_card.dart';

class SearchResultList extends StatelessWidget {
  final List<PersonModel> persons;

  const SearchResultList({
    super.key,
    required this.persons,
  });

  @override
  Widget build(BuildContext context) {
    if (persons.isEmpty) {
      return const Center(
        child: Text(
          "لا توجد نتائج",
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    return ListView.builder(
      itemCount: persons.length,
      itemBuilder: (_, index) {
        return PersonCard(
          person: persons[index],
        );
      },
    );
  }
}
