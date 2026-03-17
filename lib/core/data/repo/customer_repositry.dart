import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tafseel_app/core/data/models/customer_model.dart';

class CustomerRepositry {
  final FirebaseFirestore firestore;

  CustomerRepositry(this.firestore);

  String get _uid => FirebaseAuth.instance.currentUser!.uid;

  CollectionReference get _customersCollection =>
      firestore.collection("users").doc(_uid).collection("customers");

  // Get Customers
  Future<List<CustomerModel>> getCustomers() async {
    final snapshot = await _customersCollection.get();
    return snapshot.docs
        .map(
          (doc) =>
              CustomerModel.fromMap(doc.id, doc.data() as Map<String, dynamic>),
        )
        .toList();
  }

  // Add Customer
  Future<void> addCustomer(CustomerModel customer) async {
    await _customersCollection.doc(customer.id).set(customer.toMap());
  }

  // Delete Customer
  Future<void> deleteCustomer(String id) async {
    await _customersCollection.doc(id).delete();
  }

  // Update Customer
  Future<void> updateCustomer(CustomerModel customer) async {
    await _customersCollection.doc(customer.id).update(customer.toMap());
  }
}
