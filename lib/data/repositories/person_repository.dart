import 'dart:io';

import '../../models/person_model.dart';
import '../datasources/firestore_service.dart';

class PersonRepository {
  final FirestoreService _service = FirestoreService.instance;

  static final PersonRepository instance = PersonRepository();

  Stream<List<PersonModel>> getAll() {
    return _service.getActivePersons();
  }

  Stream<List<PersonModel>> getArchive() {
    return _service.getArchivedPersons();
  }

  Future<void> add(PersonModel person) {
    return _service.addPerson(person);
  }

  Future<void> update(PersonModel person) {
    return _service.updatePerson(person);
  }

  Future<void> archive(String id) {
    return _service.archivePerson(id);
  }

  Future<void> restore(String id) {
    return _service.restorePerson(id);
  }

  Future<void> delete(String id) {
    return _service.deleteForever(id);
  }

  Future<PersonModel?> getById(String id) {
    return _service.getPerson(id);
  }

  Future<List<PersonModel>> search(String text) {
    return _service.search(text);
  }

  Future<Object?> uploadImage(File image) async {
    return null;
  }
}
