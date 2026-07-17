import '../../../data/repositories/person_repository.dart';
import '../../../models/person_model.dart';

class SearchService {
  SearchService._();

  static final instance = SearchService._();

  final PersonRepository repository = PersonRepository.instance;

  Stream<List<PersonModel>> getPersons() {
    return repository.getAll();
  }
}
