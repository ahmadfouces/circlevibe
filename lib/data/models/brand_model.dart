import 'package:cloud_firestore/cloud_firestore.dart';

class BrandModel {
  final String id;
  final String name;
  final String logoUrl;
  final String? coverImageUrl;
  final String? description;
  final String? website;
  final bool isVerified;
  final bool isActive;
  final bool isFeatured;
  final int followerCount;
  final List<String> categories;
  final DateTime? joinedAt;

  BrandModel({
    required this.id,
    required this.name,
    required this.logoUrl,
    this.coverImageUrl,
    this.description,
    this.website,
    this.isVerified = false,
    this.isActive = true,
    this.isFeatured = false,
    this.followerCount = 0,
    this.categories = const [],
    this.joinedAt,
  });

  factory BrandModel.fromMap(Map<String, dynamic> m, String id) {
    return BrandModel(
      id: id,
      name: m['name'] ?? '',
      logoUrl: m['logoUrl'] ?? '',
      coverImageUrl: m['coverImageUrl'],
      description: m['description'],
      website: m['website'],
      isVerified: m['isVerified'] ?? false,
      isActive: m['isActive'] ?? true,
      isFeatured: m['isFeatured'] ?? false,
      followerCount: m['followerCount'] ?? 0,
      categories: List<String>.from(m['categories'] ?? []),
      joinedAt: m['joinedAt'] is Timestamp
          ? (m['joinedAt'] as Timestamp).toDate()
          : (m['joinedAt'] != null
              ? DateTime.tryParse(m['joinedAt'].toString())
              : null),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'logoUrl': logoUrl,
      'coverImageUrl': coverImageUrl,
      'description': description,
      'website': website,
      'isVerified': isVerified,
      'isActive': isActive,
      'isFeatured': isFeatured,
      'followerCount': followerCount,
      'categories': categories,
      'joinedAt': joinedAt?.toIso8601String(),
    };
  }

  BrandModel copyWith({
    String? id,
    String? name,
    String? logoUrl,
    String? coverImageUrl,
    String? description,
    String? website,
    bool? isVerified,
    bool? isActive,
    bool? isFeatured,
    int? followerCount,
    List<String>? categories,
    DateTime? joinedAt,
  }) {
    return BrandModel(
      id: id ?? this.id,
      name: name ?? this.name,
      logoUrl: logoUrl ?? this.logoUrl,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      description: description ?? this.description,
      website: website ?? this.website,
      isVerified: isVerified ?? this.isVerified,
      isActive: isActive ?? this.isActive,
      isFeatured: isFeatured ?? this.isFeatured,
      followerCount: followerCount ?? this.followerCount,
      categories: categories ?? this.categories,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
