import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

abstract class QueryAnalyticsEvent extends Equatable {
  const QueryAnalyticsEvent();

  @override
  List<Object> get props => [];
}

class LoadCustomers extends QueryAnalyticsEvent {}

class CustomerChanged extends QueryAnalyticsEvent {
  final String customerId;

  const CustomerChanged({required this.customerId});

  @override
  List<Object> get props => [customerId];
}

class LoadUsers extends QueryAnalyticsEvent {
  final String customerId;

  const LoadUsers({required this.customerId});

  @override
  List<Object> get props => [customerId];
}

// States
abstract class QueryAnalyticsState extends Equatable {
  const QueryAnalyticsState();

  @override
  List<Object> get props => [];
}

class QueryAnalyticsInitial extends QueryAnalyticsState {}

class QueryAnalyticsLoading extends QueryAnalyticsState {}

class QueryAnalyticsLoaded extends QueryAnalyticsState {
  final List<Customer> customers;
  final List<User> users;
  final String? selectedCustomerId;
  final String? selectedUserId;

  const QueryAnalyticsLoaded({
    required this.customers,
    required this.users,
    this.selectedCustomerId,
    this.selectedUserId,
  });

  @override
  List<Object> get props => [customers, users, selectedCustomerId ?? '', selectedUserId ?? ''];
}

class QueryAnalyticsError extends QueryAnalyticsState {
  final String error;

  const QueryAnalyticsError({required this.error});

  @override
  List<Object> get props => [error];
}

// Models
class Customer {
  final String id;
  final String name;

  const Customer({required this.id, required this.name});
}

class User {
  final String id;
  final String name;
  final String customerId;

  const User({required this.id, required this.name, required this.customerId});
}

// BLOC
class QueryAnalyticsBloc extends Bloc<QueryAnalyticsEvent, QueryAnalyticsState> {
  QueryAnalyticsBloc() : super(QueryAnalyticsInitial()) {
    on<LoadCustomers>(_onLoadCustomers);
    on<CustomerChanged>(_onCustomerChanged);
    on<LoadUsers>(_onLoadUsers);
  }

  void _onLoadCustomers(
    LoadCustomers event,
    Emitter<QueryAnalyticsState> emit,
  ) async {
    emit(QueryAnalyticsLoading());

    try {
      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 500));

      const customers = [
        Customer(id: '1', name: 'Customer A'),
        Customer(id: '2', name: 'Customer B'),
        Customer(id: '3', name: 'Customer C'),
        Customer(id: '4', name: 'Customer D'),
      ];

      emit(const QueryAnalyticsLoaded(
        customers: customers,
        users: [],
      ));
    } catch (e) {
      emit(QueryAnalyticsError(error: e.toString()));
    }
  }

  void _onCustomerChanged(
    CustomerChanged event,
    Emitter<QueryAnalyticsState> emit,
  ) {
    final currentState = state;
    if (currentState is QueryAnalyticsLoaded) {
      emit(QueryAnalyticsLoaded(
        customers: currentState.customers,
        users: [],
        selectedCustomerId: event.customerId,
        selectedUserId: null,
      ));
      
      // Load users for the selected customer
      add(LoadUsers(customerId: event.customerId));
    }
  }

  void _onLoadUsers(
    LoadUsers event,
    Emitter<QueryAnalyticsState> emit,
  ) async {
    final currentState = state;
    if (currentState is QueryAnalyticsLoaded) {
      try {
        // Simulate API call
        await Future.delayed(const Duration(milliseconds: 300));

        final users = [
          User(id: '1', name: 'User 1', customerId: event.customerId),
          User(id: '2', name: 'User 2', customerId: event.customerId),
          User(id: '3', name: 'User 3', customerId: event.customerId),
          User(id: '4', name: 'User 4', customerId: event.customerId),
        ];

        emit(QueryAnalyticsLoaded(
          customers: currentState.customers,
          users: users,
          selectedCustomerId: currentState.selectedCustomerId,
          selectedUserId: currentState.selectedUserId,
        ));
      } catch (e) {
        emit(QueryAnalyticsError(error: e.toString()));
      }
    }
  }
}
