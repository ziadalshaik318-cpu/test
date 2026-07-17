import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/person_model.dart';
import '../data/repositories/person_repository.dart';

final personRepositoryProvider = Provider<PersonRepository>((ref) {
  return PersonRepository();
});

final personsProvider = StreamProvider<List<PersonModel>>((ref) {
  return ref.read(personRepositoryProvider).getAll();
});
