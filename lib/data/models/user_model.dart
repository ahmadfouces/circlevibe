import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String email;
  final String name;
  final String? profileImage;
  final String? phone;
  final bool isGuest;
  final List<String> favorites;
  final List<String> followedBrands;
  final int vibeCoins;
  final String memberStatus;
  final DateTime? createdAt;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.profileImage,
    this.phone,
    this.isGuest = false,
    this.favorites = const [],
    this.followedBrands = const [],
    this.vibeCoins = 0,
    this.memberStatus = 'Starter',
    this.createdAt,
  });

  factory UserModel.fromMap(Map<String, dynamic> m, String id) {
    return UserModel(
      id: id,
      email: m['email'] ?? '',
      name: m['name'] ?? '',
      profileImage: m['profileImage'],
      phone: m['phone'],
      isGuest: m['isGuest'] ?? false,
      favorites: List<String>.from(m['favorites'] ?? []),
      followedBrands: List<String>.from(m['followedBrands'] ?? []),
      vibeCoins: m['vibeCoins'] ?? 0,
      memberStatus: m['memberStatus'] ?? 'Starter',
      createdAt: m['createdAt'] is Timestamp
          ? (m['createdAt'] as Timestamp).toDate()
          : (m['createdAt'] != null
              ? DateTime.tryParse(m['createdAt'].toString())
              : null),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'profileImage': profileImage,
      'phone': phone,
      'isGuest': isGuest,
      'favorites': favorites,
      'followedBrands': followedBrands,
      'vibeCoins': vibeCoins,
      'memberStatus': memberStatus,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? profileImage,
    String? phone,
    bool? isGuest,
    List<String>? favorites,
    List<String>? followedBrands,
    int? vibeCoins,
    String? memberStatus,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      profileImage: profileImage ?? this.profileImage,
      phone: phone ?? this.phone,
      isGuest: isGuest ?? this.isGuest,
      favorites: favorites ?? this.favorites,
      followedBrands: followedBrands ?? this.followedBrands,
      vibeCoins: vibeCoins ?? this.vibeCoins,
      memberStatus: memberStatus ?? this.memberStatus,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
