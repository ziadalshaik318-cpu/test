import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../models/person_model.dart';

class EditPersonController extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();

  final picker = ImagePicker();

  late PersonModel person;

  bool loading = false;

  final fullName = TextEditingController();
  final nationalId = TextEditingController();
  final phone = TextEditingController();
  final guardianName = TextEditingController();
  final guardianPhone = TextEditingController();
  final address = TextEditingController();
  final school = TextEditingController();
  final college = TextEditingController();

  DateTime? birthDate;

  String gender = "Male";
  String educationLevel = "Primary";

  /// صور موجودة بالفعل على Firebase
  List<String> oldImages = [];

  /// صور جديدة من الجهاز
  List<XFile> newImages = [];

  void initialize(PersonModel model) {
    person = model;

    fullName.text = model.fullName;
    nationalId.text = model.nationalId;
    phone.text = model.phone;
    guardianName.text = model.guardianName;
    guardianPhone.text = model.guardianPhone;
    address.text = model.address;
    school.text = model.school;
    college.text = model.college;

    birthDate = model.birthDate;
    gender = model.gender;
    educationLevel = model.educationLevel;

    oldImages = List.from(model.images);

    notifyListeners();
  }

  Future<void> pickImages() async {
    final files = await picker.pickMultiImage(
      imageQuality: 80,
    );

    if (files.isNotEmpty) {
      newImages.addAll(files);
      notifyListeners();
    }
  }

  Future<void> captureImage() async {
    final file = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (file != null) {
      newImages.add(file);
      notifyListeners();
    }
  }

  void removeOldImage(int index) {
    oldImages.removeAt(index);
    notifyListeners();
  }

  void removeNewImage(int index) {
    newImages.removeAt(index);
    notifyListeners();
  }

  @override
  void dispose() {
    fullName.dispose();
    nationalId.dispose();
    phone.dispose();
    guardianName.dispose();
    guardianPhone.dispose();
    address.dispose();
    school.dispose();
    college.dispose();
    super.dispose();
  }
}
