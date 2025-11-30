import 'package:rest_apis/models/LoginModel.dart';

class LoginStates{}
class InitialLoginState extends LoginStates{}
class LoginSuccessState extends LoginStates{
  LoginModel? loginModel;
  LoginSuccessState(this.loginModel);
}
class LoginErrorState extends LoginStates{}
class GetUsersSuccessState extends LoginStates{}
class GetUsersErrorState extends LoginStates{}
class GetUsersLoadingState extends LoginStates{}
class ChangePasswordVisibilityState extends LoginStates{}