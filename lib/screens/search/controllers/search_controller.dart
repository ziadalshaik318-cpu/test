import 'package:flutter/material.dart';

import '../../../models/person_model.dart';
import '../../../data/repositories/person_repository.dart';

class SearchController extends ChangeNotifier {
  final PersonRepository repository = PersonRepository.instance;

  final TextEditingController searchController = TextEditingController();

  List<PersonModel> persons = [];

  List<PersonModel> filtered = [];

  bool loading = true;

  SearchController() {
    loadPersons();

    searchController.addListener(search);
  }

  void loadPersons() {
    repository.getAll().listen((event) {
      persons = event;

      filtered = event;

      loading = false;

      notifyListeners();
    });
  }

  void search() {
    final keyword = searchController.text.toLowerCase();

    filtered = persons.where((person) {
      return person.fullName.toLowerCase().contains(keyword) ||
          person.phone.contains(keyword) ||
          person.nationalId.contains(keyword);
    }).toList();

    notifyListeners();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
