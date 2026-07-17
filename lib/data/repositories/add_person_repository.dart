import '../../models/person_model.dart';
import '../datasources/firestore_service.dart';

class AddPersonRepository {
  final FirestoreService _service = FirestoreService.instance;

  Future<void> addPerson(PersonModel person) async {
    await _service.addPerson(person);
  }
}
