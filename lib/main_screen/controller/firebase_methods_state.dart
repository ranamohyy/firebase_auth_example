part of 'firebase_methods_cubit.dart';

abstract class FirebaseMethodsState {}

class FirebaseAuthInitial extends FirebaseMethodsState {}

class FirebaseAuthLoading extends FirebaseMethodsState {}

class FirebaseAuthFailure extends FirebaseMethodsState {
  final String errMsg;
  FirebaseAuthFailure(this.errMsg);
}

class FirebaseAuthSuccess extends FirebaseMethodsState {
  final String msg;
  FirebaseAuthSuccess(this.msg);
}
