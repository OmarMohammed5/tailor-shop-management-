import 'package:bloc/bloc.dart';
import 'package:tafseel_app/core/data/models/customer_model.dart';
import 'package:tafseel_app/core/data/repo/customer_repositry.dart';

part 'customer_state.dart';

class CustomerCubit extends Cubit<CustomerState> {
  final CustomerRepositry repositry;

  CustomerCubit(this.repositry) : super(CustomerInitial()) {
    loadCustomers();
  }

  List<CustomerModel> _allCustomers = [];

  String _selectedStatus = "الكل";
  String _searchQuery = "";

  // Load Customers
  Future<void> loadCustomers() async {
    try {
      emit(CustomerLoading());

      _allCustomers.clear();

      final customers = await repositry.getCustomers();

      _allCustomers = customers;

      _applyFilters();
    } catch (e) {
      emit(CustomerError("Error : ${e.toString()}"));
    }
  }

  // Add Customer
  Future<void> addCustomer(CustomerModel customer) async {
    await repositry.addCustomer(customer);
    await loadCustomers();
  }

  // Remove Customer
  Future<void> removeCustomer(String id) async {
    await repositry.deleteCustomer(id);
    await loadCustomers();
  }

  // Search
  void searchCustomers(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  /// clear search field
  void clearSearch() {
    _searchQuery = "";
    _selectedStatus = "الكل";
    _applyFilters();
  }

  // Filter by status
  void filterCustomers(String status) {
    _selectedStatus = status;
    _applyFilters();
  }

  // Apply both search + filter together
  void _applyFilters() {
    List<CustomerModel> filtered = _allCustomers;

    // Filter by status
    if (_selectedStatus != "الكل") {
      filtered = filtered.where((c) => c.status == _selectedStatus).toList();
    }

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where(
            (c) =>
                c.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                c.phone.contains(_searchQuery),
          )
          .toList();
    }

    emit(CustomerLoaded(filtered));
  }

  // Update Data Customer
  Future<void> updateCustomer(CustomerModel customer) async {
    await repositry.updateCustomer(customer);
    await loadCustomers();
  }

  void clearCustomers() {
    _allCustomers = [];
    _searchQuery = "";
    _selectedStatus = "الكل";
    emit(CustomerInitial());
  }
}
