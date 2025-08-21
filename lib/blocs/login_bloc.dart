import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// Events
abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object> get props => [];
}

class LoginSubmitted extends LoginEvent {
  final String countryCode;
  final String mobileNumber;
  final String password;

  const LoginSubmitted({
    required this.countryCode,
    required this.mobileNumber,
    required this.password,
  });

  @override
  List<Object> get props => [countryCode, mobileNumber, password];
}

class LoginReset extends LoginEvent {}

// States
abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final String message;

  const LoginSuccess({required this.message});

  @override
  List<Object> get props => [message];
}

class LoginFailure extends LoginState {
  final String error;

  const LoginFailure({required this.error});

  @override
  List<Object> get props => [error];
}

// BLOC
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
    on<LoginReset>(_onLoginReset);
  }

  void _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Validate inputs
      if (event.mobileNumber.isEmpty) {
        emit(const LoginFailure(error: 'Mobile number is required'));
        return;
      }

      if (event.password.isEmpty) {
        emit(const LoginFailure(error: 'Password is required'));
        return;
      }

      if (event.password.length < 6) {
        emit(const LoginFailure(error: 'Password must be at least 6 characters'));
        return;
      }

      // Simulate successful login
      emit(const LoginSuccess(message: 'Login successful!'));
    } catch (e) {
      emit(LoginFailure(error: e.toString()));
    }
  }

  void _onLoginReset(
    LoginReset event,
    Emitter<LoginState> emit,
  ) {
    emit(LoginInitial());
  }
}
