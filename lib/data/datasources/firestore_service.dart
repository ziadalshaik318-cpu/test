import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/person_model.dart';

class FirestoreService {
  FirestoreService._();

  static final FirestoreService instance = FirestoreService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get persons =>
      _firestore.collection("persons");

  // ==========================
  // Add Person
  // ==========================

  Future<void> addPerson(PersonModel person) async {
    await persons.doc(person.id).set(person.toJson());
  }

  // ==========================
  // Update Person
  // ==========================

  Future<void> updatePerson(PersonModel person) async {
    await persons.doc(person.id).update(person.toJson());
  }

  // ==========================
  // Soft Delete
  // ==========================

  Future<void> archivePerson(String id) async {
    await persons.doc(id).update({
      "isDeleted": true,
      "updatedAt": FieldValue.serverTimestamp(),
    });
  }

  // ==========================
  // Restore
  // ==========================

  Future<void> restorePerson(String id) async {
    await persons.doc(id).update({
      "isDeleted": false,
      "updatedAt": FieldValue.serverTimestamp(),
    });
  }

  // ==========================
  // Delete Forever
  // ==========================

  Future<void> deleteForever(String id) async {
    await persons.doc(id).delete();
  }

  // ==========================
  // Get Person
  // ==========================

  Future<PersonModel?> getPerson(String id) async {
    final doc = await persons.doc(id).get();

    if (!doc.exists) return null;

    return PersonModel.fromJson(doc.data()!);
  }

  // ==========================
  // Stream Persons
  // ==========================

  Stream<List<PersonModel>> getPersons() {
    return persons.snapshots().map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => PersonModel.fromJson(doc.data()),
              )
              .toList(),
        );
  }

  // ==========================
  // Active Persons
  // ==========================

  Stream<List<PersonModel>> getActivePersons() {
    return persons.where("isDeleted", isEqualTo: false).snapshots().map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => PersonModel.fromJson(doc.data()),
              )
              .toList(),
        );
  }

  // ==========================
  // Archived Persons
  // ==========================

  Stream<List<PersonModel>> getArchivedPersons() {
    return persons.where("isDeleted", isEqualTo: true).snapshots().map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => PersonModel.fromJson(doc.data()),
              )
              .toList(),
        );
  }

  // ==========================
  // Search
  // ==========================

  Future<List<PersonModel>> search(String text) async {
    final snapshot = await persons.get();

    final all =
        snapshot.docs.map((e) => PersonModel.fromJson(e.data())).toList();

    return all.where((person) {
      return person.fullName.toLowerCase().contains(text.toLowerCase()) ||
          person.nationalId.contains(text);
    }).toList();
  }

  // ==========================
  // Dashboard Count
  // ==========================

  Future<int> totalPersons() async {
    final snapshot = await persons.get();
    return snapshot.docs.length;
  }

  Future<int> totalGraduated() async {
    final snapshot = await persons.where("graduated", isEqualTo: true).get();

    return snapshot.docs.length;
  }

  Future<int> totalArchived() async {
    final snapshot = await persons.where("isDeleted", isEqualTo: true).get();

    return snapshot.docs.length;
  }
}
