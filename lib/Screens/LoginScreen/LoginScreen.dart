import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_apis/AppCubit/LoginCubit.dart';
import 'package:rest_apis/AppCubit/LoginStates.dart';
import 'package:rest_apis/Screens/On_boarding/On_boarding.dart';
import 'package:rest_apis/Screens/ShopLayout/ShopLayout.dart';
import 'package:rest_apis/Screens/UsersDataScreen/UsersDataScreen.dart';
import 'package:rest_apis/SharedPreferences/SharedPreferences.dart';
import 'package:rest_apis/Themes/AppThemes.dart';

import '../../Constants/Constants.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    var usernameController = TextEditingController();
    var passwordController = TextEditingController();
    var formKey = GlobalKey<FormState>();
    return BlocConsumer<LoginCubit, LoginStates>(
      builder: (context, state) {
        var cubit = LoginCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            title: Text("Login Screen"),
            actions: [
              IconButton(
                onPressed: (){
                cubit.getUsersData();
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Usersdatascreen()));
              }, icon: Icon(Icons.download_for_offline_rounded),    tooltip: "Download Users",),
            ],
            leading: TextButton(
                onPressed: () {
                  CacheHelper.removeData(key: "onBoarding").then((value) {
                    if (value) {
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                              builder: (context) => OnBoarding()),
                              (route) => false);
                    }
                  });
                },
                child:Icon(Icons.arrow_back_ios_new_sharp)) ,
          ),
          body: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20)),
                          prefixIcon: Icon(Icons.person),
                          label: Text(
                            "username",
                            style: TextStyle(color: Colors.grey[500]),
                          ),
                        ),
                        controller: usernameController,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "username can't be empty";
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      TextFormField(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20)),
                          prefixIcon: Icon(Icons.lock),
                          suffixIcon: IconButton(
                            icon: cubit.isPassword
                                ? Icon(Icons.visibility)
                                : Icon(Icons.visibility_off_rounded),
                            onPressed: () {
                              cubit.changePasswordVisibility();
                            },
                          ),
                          label: Text(
                            "password",
                            style: TextStyle(color: Colors.grey[500]),
                          ),
                        ),
                        controller: passwordController,
                        obscureText: cubit.isPassword,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "password can't be empty";
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: defaultColor,
                          ),
                          child: MaterialButton(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                cubit.userLogin(
                                    username: usernameController.text,
                                    password: passwordController.text);
                              }
                            },
                            child: Text(
                              "LOGIN",
                              style: TextStyle(color: Colors.white),
                            ),
                          )),
                      Row(
                        children: [
                          Text("Don't have an account?"),
                          TextButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(SnackBar(
                                  content: Text(
                                    "الAPI مش شغال يامولانا",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium!
                                        .copyWith(color: Colors.white),
                                  ),
                                  backgroundColor: Colors.blue,
                                  showCloseIcon: true,
                                  behavior: SnackBarBehavior.floating,
                                  closeIconColor: Colors.white,
                                ));
                              },
                              child: Text("Rigester")),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
      listener: (context, state) {
        if (state is LoginSuccessState) {


          // Save both token and userId at the same time
          CacheHelper.putData(key: "token", value: state.loginModel!.accesstoken).then((_) {
            CacheHelper.putData(key: "userId", value: state.loginModel!.id).then((_) {
              // Update your TokenManager (if you use it)
              TokenManager.token =state. loginModel!.accesstoken;
              TokenManager.id = state.loginModel!.id;

              print("Token saved: ${state.loginModel!.accesstoken}");
              print("User ID saved: ${state.loginModel!.id}");

              // Navigate to home and remove all previous routes
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const Shoplayout()),
                    (route) => false,
              );

              // Show welcome message
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Welcome ${state.loginModel!.username }!"),
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 2),
                ),
              );
            });
          });

        }
        else if (state is LoginErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Login failed. Please try again."),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
    );
  }
}
