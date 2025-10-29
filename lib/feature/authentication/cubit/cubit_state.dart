import '../../../core/firebase/models/user_model.dart';

sealed class AuthState{}
class AuthInitialState extends AuthState{}

class AuthSuccessState extends AuthState{
  final UserModel user;
  AuthSuccessState({required this.user});
}

class AuthErrorState extends AuthState{
  final String error;
  AuthErrorState(this.error);
}

