

import 'package:firebase/feature/data/repo/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  Future<void> authLogin( String password , String emailAddress)async{
    emit(AuthLoading());
    final user = await AuthRepo.AuthLoginWithPasswordAndEmail(password: password, emailAddress: emailAddress);
    if (user is UserCredential) {
      emit(AuthSuccess());
    }else {
      emit(AuthError());
    }
  }
  Future<void> gmailLogin()async{
    emit(AuthLoading());
    final user = await AuthRepo.signInWithGoogle();
    if (user is UserCredential) {
      emit(AuthSuccess());
    }else {
      emit(AuthError());
    }
  }
}
