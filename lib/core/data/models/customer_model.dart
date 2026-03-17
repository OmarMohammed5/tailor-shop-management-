import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tafseel_app/core/data/models/measurements_model.dart';

class CustomerModel {
  final String id;
  final String name;
  final String phone;
  final double totalPrice;
  final double paidAmount;
  final double remaining;
  final String status;
  final Timestamp createdAt;
  final MeasurementModel measurements;

  CustomerModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.totalPrice,
    required this.paidAmount,
    required this.remaining,
    required this.status,
    required this.measurements,
    required this.createdAt,
  });

  factory CustomerModel.fromMap(String id, Map<String, dynamic> map) {
    return CustomerModel(
      id: id,
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      totalPrice: (map['totalPrice'] ?? 0).toDouble(),
      paidAmount: (map['paidAmount'] ?? 0).toDouble(),
      remaining: (map['remaining'] ?? 0).toDouble(),
      status: map['status'] ?? '',
      createdAt: map['createdAt'] ?? Timestamp.now(),
      measurements: MeasurementModel.fromMap(map['measurements'] ?? {}),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'totalPrice': totalPrice,
      'paidAmount': paidAmount,
      'remaining': remaining,
      'status': status,
      'measurements': measurements.toMap(),
      'createdAt': createdAt,
    };
  }
}
