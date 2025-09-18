import 'dart:developer';
import 'package:example_auth_firebase/app_failure/app_failure.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'firebase_methods_state.dart';

class FirebaseMethodsCubit extends Cubit<FirebaseMethodsState> {
  FirebaseMethodsCubit() : super(FirebaseAuthInitial());
  final firebase = FirebaseAuth.instance;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  AppFailure appFailure=AppFailure();
  final formKey=GlobalKey<FormState>();

  Future<void> signUpWithFirebase() async {
    if(formKey.currentState!.validate()){
      return;
    }
    emit(FirebaseAuthLoading());
    try {
       await firebase.createUserWithEmailAndPassword(
          email: emailController.text, password: passwordController.text);
      emit(FirebaseAuthSuccess("Login Successful"));

    } on FirebaseAuthException catch (e) {
      log("=========================FirebaseError==============");
      final errMsg=appFailure.catchingFirebaseError(e);
      emit(FirebaseAuthFailure(errMsg));
    } catch (e) {
      log("=========================catchingError==============");
      emit(FirebaseAuthFailure(e.toString()));
    }
  }

  signInWithFirebase()async {
    if(!formKey.currentState!.validate()){
      return;
    }
    emit(FirebaseAuthLoading());
    try {
      await firebase.signInWithEmailAndPassword(
        email: emailController.text, password: passwordController.text);
        emit(FirebaseAuthSuccess("Login Successful"));
    } on FirebaseAuthException catch (e) {
      log("=========================FirebaseError==============");
      log(e.code);
      final errMsg=appFailure.catchingFirebaseError(e);
      emit(FirebaseAuthFailure(errMsg));
    } catch (e) {
      log("=========================catchingError==============");
      emit(FirebaseAuthFailure(e.toString()));
    }


  }
}
