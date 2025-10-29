import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/firebase/firebase_db.dart';
import '../../../core/firebase/models/user_model.dart';
import 'cubit_state.dart';

class AuthLogic extends Cubit<AuthState>{
  AuthLogic({required this.firebaseDataBase}) : super(AuthInitialState());

  FirebaseDataBase firebaseDataBase ;

  //signup
  Future<UserModel> signUp(String email, String password, String name) async {
    try{
      UserModel? userModel = await firebaseDataBase.signUp(email, password, name);
      if (userModel != null) {
        emit(AuthSuccessState(user: userModel));
        return userModel;
      } else {
        emit(AuthErrorState('Sign up failed.'));
        throw Exception('Sign up failed.');
      }
    }catch(error){
      emit(AuthErrorState(error.toString()));
      throw Exception(error);
    }
  }

  //login
  Future login(String email, String password) async {
    try {
      UserModel? userModel = await firebaseDataBase.login(email, password);
      if (userModel != null) {
        emit(AuthSuccessState(user: userModel));
      } else {
        emit(AuthErrorState('Login failed. User not found.'));
      }
    } catch (error) {
      emit(AuthErrorState(error.toString()));
    }
  }

}














/*import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/firebase/firebase_db.dart';
import '../../../core/firebase/models/user_model.dart';
import 'cubit_state.dart';

class CubitLogic extends Cubit<AuthState>{
  CubitLogic({required this.firebaseDataBase}) : super(AuthInitialState());

  FirebaseDataBase firebaseDataBase ;

  Future<UserModel> signUp(String email, String password, String name) async {
    UserModel userModel = await firebaseDataBase.signUp(email, password, name);
    emit(AuthSuccessState(user: userModel));
    return userModel;
  }
}*/

