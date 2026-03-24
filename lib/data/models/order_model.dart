import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String id;
  final String customerId;
  final String customerName;
  final List<Map<String, dynamic>> items;
  final String paymentMethod;
  final String status;
  final String verificationStatus;
  final bool verificationCallMade;
  final String address;
  final String phone;
  final String city;
  final String province;
  final double totalAmount;
  final double deliveryFee;
  final DateTime? createdAt;

  OrderModel({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.items,
    required this.paymentMethod,
    this.status = 'pending_verification',
    this.verificationStatus = 'pending',
    this.verificationCallMade = false,
    this.address = '',
    this.phone = '',
    this.city = '',
    this.province = '',
    this.totalAmount = 0.0,
    this.deliveryFee = 250.0,
    this.createdAt,
  });

  String get statusDisplay {
    switch (status) {
      case 'pending_verification':
        return 'Pending Verification';
      case 'confirmed':
        return 'Confirmed';
      case 'shipped':
        return 'Shipped';
      case 'delivered':
        return 'Delivered';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status;
    }
  }

  factory OrderModel.fromMap(Map<String, dynamic> m, String id) {
    return OrderModel(
      id: id,
      customerId: m['customerId'] ?? '',
      customerName: m['customerName'] ?? '',
      items: List<Map<String, dynamic>>.from(
        (m['items'] ?? []).map((i) => Map<String, dynamic>.from(i)),
      ),
      paymentMethod: m['paymentMethod'] ?? 'cod',
      status: m['status'] ?? 'pending_verification',
      verificationStatus: m['verificationStatus'] ?? 'pending',
      verificationCallMade: m['verificationCallMade'] ?? false,
      address: m['address'] ?? '',
      phone: m['phone'] ?? '',
      city: m['city'] ?? '',
      province: m['province'] ?? '',
      totalAmount: (m['totalAmount'] ?? 0).toDouble(),
      deliveryFee: (m['deliveryFee'] ?? 250).toDouble(),
      createdAt: m['createdAt'] is Timestamp
          ? (m['createdAt'] as Timestamp).toDate()
          : (m['createdAt'] != null
              ? DateTime.tryParse(m['createdAt'].toString())
              : null),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'customerId': customerId,
      'customerName': customerName,
      'items': items,
      'paymentMethod': paymentMethod,
      'status': status,
      'verificationStatus': verificationStatus,
      'verificationCallMade': verificationCallMade,
      'address': address,
      'phone': phone,
      'city': city,
      'province': province,
      'totalAmount': totalAmount,
      'deliveryFee': deliveryFee,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}
