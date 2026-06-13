
import 'package:alzytonahh_jobs/models/user_model.dart';

abstract class LoginStates {}

class LoginInitialState extends LoginStates {}

class LoginLoadingState extends LoginStates {}

class LoginSuccessState extends LoginStates {}

class LoginErrorState extends LoginStates {
  final String error;
  LoginErrorState(this.error);
}

class SuffixIsPasswordState extends LoginStates {}

class GetUserInfoLoadingState extends LoginStates {}

class GetUserInfoSuccessState extends LoginStates {
  final UsersModel userModel; // Assuming your user data model is UsersModel
  GetUserInfoSuccessState(this.userModel);
}

class GetUserInfoErrorState extends LoginStates {
  final String error;
  GetUserInfoErrorState(this.error);
}

class GetUserTypeSuccessState extends LoginStates {}

class GetUserTypeErrorState extends LoginStates {}
