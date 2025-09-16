import 'package:example_auth_firebase/main_screen/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'controller/firebase_methods_cubit.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => FirebaseMethodsCubit(),
        child: Scaffold(
            appBar: AppBar(
              title: Text("Firebase Auth Example"),
            ),
            body: Builder(
              builder: (context) {
                final cubit = context.read<FirebaseMethodsCubit>();

                return Form(
                  key: context.read<FirebaseMethodsCubit>().formKey,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: 12,
                      children: [
                        TextFormField(
                          controller: cubit.emailController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "enter your email";
                            } else if (!value.contains('@') ||
                                !value.contains('.com')) {
                              return 'enter valid Email';
                            }
                            return null;
                          },
                          decoration: InputDecoration(hintText: "Enter Your Email"),
                        ),
                        TextFormField(
                          controller: cubit.passwordController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'enter you password';
                            } else if (value.length < 7) {
                              return 'the password must be more then 7';
                            }
                            return null;
                          },
                          decoration:
                              InputDecoration(hintText: "Enter Your Password"),
                        ),
                        BlocConsumer<FirebaseMethodsCubit, FirebaseMethodsState>(
                            listener: (context, state) {
                          if (state is FirebaseAuthFailure) {
                            showToast(state.errMsg, Colors.red);
                          }
                          if (state is FirebaseAuthSuccess) {
                            showToast(state.msg, Colors.green);
                          }
                        }, builder: (context, state) {
                          final cubit = context.read<FirebaseMethodsCubit>();
                          if (state is FirebaseAuthLoading) {
                            return Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          return ElevatedButton(
                              onPressed: () {
                                cubit.signInWithFirebase();
                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue),
                              child: Text(
                                "Sign Up",
                                style: TextStyle(color: Colors.white),
                              ));
                        })
                      ],
                    ),
                  ),
                );
              }
            )));
  }
}
