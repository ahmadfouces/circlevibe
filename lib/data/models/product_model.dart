import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String id;
  final String name;
  final String brandName;
  final String brandId;
  final double price;
  final String imageUrl;
  final List<String> imageUrls;
  final bool isTrending;
  final bool isNew;
  final bool isSponsored;
  final bool isSoldOut;
  final bool isArchive;
  final String category;
  final String subCategory;
  final String description;
  final double? discountPrice;
  final List<String> availableSizes;
  final List<String> availableColors;
  final double deliveryFee;
  final int viewCount;
  final DateTime? createdAt;

  ProductModel({
    required this.id,
    required this.name,
    required this.brandName,
    required this.brandId,
    required this.price,
    required this.imageUrl,
    this.imageUrls = const [],
    this.isTrending = false,
    this.isNew = false,
    this.isSponsored = false,
    this.isSoldOut = false,
    this.isArchive = false,
    this.category = '',
    this.subCategory = '',
    this.description = '',
    this.discountPrice,
    this.availableSizes = const [],
    this.availableColors = const [],
    this.deliveryFee = 250.0,
    this.viewCount = 0,
    this.createdAt,
  });

  bool get hasDiscount => discountPrice != null && discountPrice! < price;

  int get discountPercentage {
    if (discountPrice == null || price <= 0) return 0;
    return (((price - discountPrice!) / price) * 100).round();
  }

  factory ProductModel.fromMap(Map<String, dynamic> m, String id) {
    return ProductModel(
      id: id,
      name: m['name'] ?? '',
      brandName: m['brandName'] ?? '',
      brandId: m['brandId'] ?? '',
      price: (m['price'] ?? 0).toDouble(),
      imageUrl: m['imageUrl'] ?? '',
      imageUrls: List<String>.from(m['imageUrls'] ?? []),
      isTrending: m['isTrending'] ?? false,
      isNew: m['isNew'] ?? false,
      isSponsored: m['isSponsored'] ?? false,
      isSoldOut: m['isSoldOut'] ?? false,
      isArchive: m['isArchive'] ?? false,
      category: m['category'] ?? '',
      subCategory: m['subCategory'] ?? '',
      description: m['description'] ?? '',
      discountPrice: m['discountPrice'] != null
          ? (m['discountPrice']).toDouble()
          : null,
      availableSizes: List<String>.from(m['availableSizes'] ?? []),
      availableColors: List<String>.from(m['availableColors'] ?? []),
      deliveryFee: (m['deliveryFee'] ?? 250).toDouble(),
      viewCount: m['viewCount'] ?? 0,
      createdAt: m['createdAt'] is Timestamp
          ? (m['createdAt'] as Timestamp).toDate()
          : (m['createdAt'] != null
              ? DateTime.tryParse(m['createdAt'].toString())
              : null),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'brandName': brandName,
      'brandId': brandId,
      'price': price,
      'imageUrl': imageUrl,
      'imageUrls': imageUrls,
      'isTrending': isTrending,
      'isNew': isNew,
      'isSponsored': isSponsored,
      'isSoldOut': isSoldOut,
      'isArchive': isArchive,
      'category': category,
      'subCategory': subCategory,
      'description': description,
      'discountPrice': discountPrice,
      'availableSizes': availableSizes,
      'availableColors': availableColors,
      'deliveryFee': deliveryFee,
      'viewCount': viewCount,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  ProductModel copyWith({
    String? id,
    String? name,
    String? brandName,
    String? brandId,
    double? price,
    String? imageUrl,
    List<String>? imageUrls,
    bool? isTrending,
    bool? isNew,
    bool? isSponsored,
    bool? isSoldOut,
    bool? isArchive,
    String? category,
    String? subCategory,
    String? description,
    double? discountPrice,
    List<String>? availableSizes,
    List<String>? availableColors,
    double? deliveryFee,
    int? viewCount,
    DateTime? createdAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      brandName: brandName ?? this.brandName,
      brandId: brandId ?? this.brandId,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      imageUrls: imageUrls ?? this.imageUrls,
      isTrending: isTrending ?? this.isTrending,
      isNew: isNew ?? this.isNew,
      isSponsored: isSponsored ?? this.isSponsored,
      isSoldOut: isSoldOut ?? this.isSoldOut,
      isArchive: isArchive ?? this.isArchive,
      category: category ?? this.category,
      subCategory: subCategory ?? this.subCategory,
      description: description ?? this.description,
      discountPrice: discountPrice ?? this.discountPrice,
      availableSizes: availableSizes ?? this.availableSizes,
      availableColors: availableColors ?? this.availableColors,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      viewCount: viewCount ?? this.viewCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
