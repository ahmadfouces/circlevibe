import 'package:cloud_firestore/cloud_firestore.dart';

class BrandRequestModel {
  final String id;
  final String brandName;
  final String userName;
  final String email;
  final String age;
  final String gender;
  final String profession;
  final String city;
  final String? province;
  final String? country;
  final String? state;
  final String? reason;
  final String origin;
  final String status;
  final DateTime? createdAt;

  BrandRequestModel({
    required this.id,
    required this.brandName,
    required this.userName,
    required this.email,
    required this.age,
    required this.gender,
    required this.profession,
    required this.city,
    this.province,
    this.country,
    this.state,
    this.reason,
    this.origin = 'Pakistan',
    this.status = 'pending',
    this.createdAt,
  });

  factory BrandRequestModel.fromMap(Map<String, dynamic> m, String id) {
    return BrandRequestModel(
      id: id,
      brandName: m['brandName'] ?? '',
      userName: m['userName'] ?? '',
      email: m['email'] ?? '',
      age: m['age'] ?? '',
      gender: m['gender'] ?? '',
      profession: m['profession'] ?? '',
      city: m['city'] ?? '',
      province: m['province'],
      country: m['country'],
      state: m['state'],
      reason: m['reason'],
      origin: m['origin'] ?? 'Pakistan',
      status: m['status'] ?? 'pending',
      createdAt: m['createdAt'] is Timestamp
          ? (m['createdAt'] as Timestamp).toDate()
          : (m['createdAt'] != null
              ? DateTime.tryParse(m['createdAt'].toString())
              : null),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'brandName': brandName,
      'userName': userName,
      'email': email,
      'age': age,
      'gender': gender,
      'profession': profession,
      'city': city,
      'province': province,
      'country': country,
      'state': state,
      'reason': reason,
      'origin': origin,
      'status': status,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}
