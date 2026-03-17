part of 'customer_cubit.dart';

abstract class CustomerState {
  const CustomerState();
}

final class CustomerInitial extends CustomerState {}

final class CustomerLoading extends CustomerState {}

final class CustomerLoaded extends CustomerState {
  final List<CustomerModel> customers;

  CustomerLoaded(this.customers);
}

final class CustomerError extends CustomerState {
  final String message;

  CustomerError(this.message);
}
