import 'package:flutter/material.dart';

import '../../../data/models/person_model.dart';
import '../../../data/repositories/person_repository.dart';

class DashboardController extends ChangeNotifier {
  final PersonRepository repository = PersonRepository();

  List<PersonModel> persons = [];

  bool loading = true;

  DashboardController() {
    load();
  }

  void load() {
    repository.getAll().listen((event) {
      persons = event;
      loading = false;
      notifyListeners();
    });
  }

  int get totalPersons => persons.length;

  int get graduated => persons.where((e) => e.graduated).length;

  int get archive => persons.where((e) => e.isDeleted).length;

  List<PersonModel> get recent {
    final list = [...persons];

    list.sort((a, b) {
      return b.createdAt.compareTo(a.createdAt);
    });

    return list.take(10).toList();
  }
}
