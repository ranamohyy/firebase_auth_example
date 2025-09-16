import 'dart:developer';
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
  final formKey=GlobalKey<FormState>();

  Future<void> signUpWithFirebase() async {
    emit(FirebaseAuthLoading());

    try {
      log("=========================successsLogin==============");
      if(formKey.currentState!.validate()){
      final user = await firebase.createUserWithEmailAndPassword(
          email: emailController.text, password: passwordController.text);
      emit(FirebaseAuthSuccess("Login Successful"));
      }
      else{
        emit(FirebaseAuthInitial());
      }
    } on FirebaseAuthException catch (e) {
      log("=========================FirebaseError==============");

      if (e.code == 'weak-password') {
        emit(FirebaseAuthFailure("The password provided is too weak"));
      } else if (e.code == 'email-already-in-use') {
        emit(FirebaseAuthFailure('The account already exists for that email.'));
      }
      else {
        emit(FirebaseAuthFailure("error undefined"));
      }
    } catch (e) {
      log("=========================catchingError==============");
      emit(FirebaseAuthFailure(e.toString()));
    }
  }

  signInWithFirebase()async {

    emit(FirebaseAuthLoading());

    try {
      log("=========================successsLogin==============");
      if(formKey.currentState!.validate()){
        final user =await firebase.signInWithEmailAndPassword(
            email: emailController.text, password: passwordController.text);
        emit(FirebaseAuthSuccess("Login Successful"));
      }
      else{
        emit(FirebaseAuthInitial());
      }
    } on FirebaseAuthException catch (e) {
      log("=========================FirebaseError==============");

      if (e.code == 'user-not-found') {
        emit(FirebaseAuthFailure("The password provided is too weak"));
      }
      else if (e.code == 'wrong-password') {
        emit(FirebaseAuthFailure('The account already exists for that email.'));
      }
      else if (e.code == 'invalid-credential') {
        emit(FirebaseAuthFailure('Password is wrong'));
      }
      else {
        print("----------------${e.code}-----------------------");
        emit(FirebaseAuthFailure("error undefined"));
      }
    } catch (e) {
      log("=========================catchingError==============");
      emit(FirebaseAuthFailure(e.toString()));
    }


  }
}
