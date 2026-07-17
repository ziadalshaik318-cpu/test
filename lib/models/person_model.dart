import 'package:cloud_firestore/cloud_firestore.dart';

class PersonModel {
  final String id;

  final String fullName;

  final String nationalId;

  final DateTime birthDate;

  final String gender;

  final String phone;

  final String address;

  final String guardianName;

  final String guardianPhone;

  final String educationLevel;

  final String school;

  final String college;

  final int graduationYear;

  final bool graduated;

  final bool isDeleted;

  final List<String> images;

  final DateTime createdAt;

  final DateTime updatedAt;

  const PersonModel({
    required this.id,
    required this.fullName,
    required this.nationalId,
    required this.birthDate,
    required this.gender,
    required this.phone,
    required this.address,
    required this.guardianName,
    required this.guardianPhone,
    required this.educationLevel,
    required this.school,
    required this.college,
    required this.graduationYear,
    required this.graduated,
    required this.isDeleted,
    required this.images,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PersonModel.fromJson(Map<String, dynamic> json) {
    return PersonModel(
      id: json["id"] ?? "",
      fullName: json["fullName"] ?? "",
      nationalId: json["nationalId"] ?? "",
      birthDate: (json["birthDate"] as Timestamp).toDate(),
      gender: json["gender"] ?? "",
      phone: json["phone"] ?? "",
      address: json["address"] ?? "",
      guardianName: json["guardianName"] ?? "",
      guardianPhone: json["guardianPhone"] ?? "",
      educationLevel: json["educationLevel"] ?? "",
      school: json["school"] ?? "",
      college: json["college"] ?? "",
      graduationYear: json["graduationYear"] ?? 0,
      graduated: json["graduated"] ?? false,
      isDeleted: json["isDeleted"] ?? false,
      images: List<String>.from(
        json["images"] ?? [],
      ),
      createdAt: (json["createdAt"] as Timestamp).toDate(),
      updatedAt: (json["updatedAt"] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "fullName": fullName,
      "nationalId": nationalId,
      "birthDate": Timestamp.fromDate(birthDate),
      "gender": gender,
      "phone": phone,
      "address": address,
      "guardianName": guardianName,
      "guardianPhone": guardianPhone,
      "educationLevel": educationLevel,
      "school": school,
      "college": college,
      "graduationYear": graduationYear,
      "graduated": graduated,
      "isDeleted": isDeleted,
      "images": images,
      "createdAt": Timestamp.fromDate(createdAt),
      "updatedAt": Timestamp.fromDate(updatedAt),
    };
  }

  PersonModel copyWith({
    String? id,
    String? fullName,
    String? nationalId,
    DateTime? birthDate,
    String? gender,
    String? phone,
    String? address,
    String? guardianName,
    String? guardianPhone,
    String? educationLevel,
    String? school,
    String? college,
    int? graduationYear,
    bool? graduated,
    bool? isDeleted,
    List<String>? images,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PersonModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      nationalId: nationalId ?? this.nationalId,
      birthDate: birthDate ?? this.birthDate,
      gender: gender ?? this.gender,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      guardianName: guardianName ?? this.guardianName,
      guardianPhone: guardianPhone ?? this.guardianPhone,
      educationLevel: educationLevel ?? this.educationLevel,
      school: school ?? this.school,
      college: college ?? this.college,
      graduationYear: graduationYear ?? this.graduationYear,
      graduated: graduated ?? this.graduated,
      isDeleted: isDeleted ?? this.isDeleted,
      images: images ?? this.images,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
