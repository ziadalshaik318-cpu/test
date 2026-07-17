import '../../../data/repositories/person_repository.dart';
import '../../../models/person_model.dart';

class EditPersonService {
  EditPersonService._();

  static final instance = EditPersonService._();

  final _repository = PersonRepository();

  Future<void> updatePerson(PersonModel person) async {
    await _repository.update(person);
  }
}
