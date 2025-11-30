import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_apis/Network/DioHelper.dart';
import 'package:rest_apis/Network/EndPoints.dart';
import 'package:rest_apis/models/LoginModel.dart';
import 'package:rest_apis/models/getAllUsersModel.dart';

import 'LoginStates.dart';

class LoginCubit extends Cubit<LoginStates>{
  LoginCubit():super(InitialLoginState());
  static LoginCubit get(context)=>BlocProvider.of(context);

  LoginModel? loginModel;
  void userLogin({
    required String username,
    required String password,
}){
    DioHelper.postData(url:LOGIN, data: {
      "username":username,
      "password":password,
    }).then((value){
       loginModel=LoginModel.fromJson(value.data);
      print("login success ${loginModel!.email}");
      emit(LoginSuccessState(loginModel));
    }).catchError((error){
      print("error is (cubit)${error.toString()}");
      emit(LoginErrorState());
    });
  }

  GetUsersModel? getUsersModel;
  Future getUsersData(){
    emit(GetUsersLoadingState());
   return DioHelper.getData(url:GET_USERS,).then((value){
       getUsersModel=GetUsersModel.fromJson(value.data);
      emit(GetUsersSuccessState());
    }).catchError((error){
      print("error is ${error.toString()}");
      emit(GetUsersErrorState());
    });
  }

  bool isPassword=true;
  void changePasswordVisibility(){
    isPassword=!isPassword;
    emit(ChangePasswordVisibilityState());
  }
}