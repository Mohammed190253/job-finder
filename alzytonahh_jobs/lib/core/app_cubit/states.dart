

import 'package:alzytonahh_jobs/models/login_model.dart';

abstract class LogInStates{}

class LogInInitialState extends LogInStates {}

class LogInLoadingState extends LogInStates {}

class BottomNavState extends LogInStates {}

class getJobLoadingState extends LogInStates {}



class LogInSuccessState extends LogInStates
{
  final LoginModel logModel;
  final String userType;

  LogInSuccessState(this.logModel, this.userType);
}




class LogInErrorState extends LogInStates
{
  final String error;

  LogInErrorState(this.error);
}

class RegisterLoadingState extends LogInStates {}

class RegisterSuccessState extends LogInStates
{

  RegisterSuccessState();
}

class RegisterErrorState extends LogInStates
{
  final String error;

  RegisterErrorState(this.error);
}

class CreateUserLoadingState extends LogInStates {}

class CreateUserSuccessState extends LogInStates
{


  CreateUserSuccessState();
}

class CreateUserErrorState extends LogInStates
{
  final String error;

  CreateUserErrorState(this.error);
}
class LogInChangePasswordVisibilityState extends LogInStates {}

class PostsUpdatedState extends LogInStates {}

class UserInfoUpdatedState extends LogInStates {}

class PostUpdatedState extends LogInStates {}

class PostCreatedState extends LogInStates {}

class JobsMatchedState extends LogInStates {}

class CameFromRegisterState extends LogInStates {}

class ShowInfoPromptState extends LogInStates {}

class profiledataLoaded extends LogInStates {}

class ApplicationLoading extends LogInStates {}

class ApplicationSuccess extends LogInStates {}

class GetCompanyDataSuccessState extends LogInStates {}
class GetCompanyDataEmptyState extends LogInStates {}

class GetUserErrorState extends LogInStates
{
  final String error;

  GetUserErrorState(this.error);
}

class GetUserSuccessState extends LogInStates {}

class PostCreationNotAllowedState extends LogInStates {}

class GetCompanyDataErrorState extends LogInStates
{
  final String error;

  GetCompanyDataErrorState(this.error);
}

class ApplicationError extends LogInStates
{
  final String error;

  ApplicationError(this.error);
}

class GetCompanyPostsLoadingState extends LogInStates {}

class GetCompanyPostsSuccessState extends LogInStates {}
class ChangeEditSuccessState extends LogInStates {}
class ChangeEditLoadingState extends LogInStates {}

class GetCompanyPostsErrorState extends LogInStates
{
  final String error;

  GetCompanyPostsErrorState(this.error);
}


