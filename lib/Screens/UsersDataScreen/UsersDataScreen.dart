import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_apis/AppCubit/LoginCubit.dart';
import 'package:rest_apis/AppCubit/LoginStates.dart';

class Usersdatascreen extends StatelessWidget {
  const Usersdatascreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginStates>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = LoginCubit.get(context);
          if (cubit.getUsersModel == null || state is GetUsersLoadingState)
            return Scaffold(body: Center(child: CircularProgressIndicator()));
          return Scaffold(
            appBar: AppBar(
              title: Text("USERS DATA"),
            ),
            body: ListView.separated(
              physics: BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Text("Username: ",
                              style: TextStyle(color: Colors.blue)),
                          Text("${cubit.getUsersModel!.users[index].username}"),
                          GestureDetector(
                            onTap: () {
                              Clipboard.setData(ClipboardData(
                                text: cubit.getUsersModel!.users[index].username
                                    .toString(),
                              ));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(

                                  content:
                                      Text("username copied to clipboard!",style: TextStyle(color: Colors.grey),),
                                  duration: Duration(seconds: 1),
                                  backgroundColor: Colors.white,
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            child: Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Icon(Icons.copy,
                                  size: 18, color: Colors.grey),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Text("Password: ",
                              style: TextStyle(color: Colors.blue)),
                          Text("${cubit.getUsersModel!.users[index].password}"),
                          GestureDetector(
                            onTap: () {
                              Clipboard.setData(ClipboardData(
                                text: cubit.getUsersModel!.users[index].password
                                    .toString(),
                              ));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(

                                  content:
                                  Text("password copied to clipboard!",style: TextStyle(color: Colors.grey),),
                                  duration: Duration(seconds: 1),
                                  backgroundColor: Colors.white,
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            child: Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Icon(Icons.copy,
                                  size: 18, color: Colors.grey),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Text("ID: ", style: TextStyle(color: Colors.blue)),
                          Text("${cubit.getUsersModel!.users[index].id}"),
                          GestureDetector(
                            onTap: () {
                              Clipboard.setData(ClipboardData(
                                text: cubit.getUsersModel!.users[index].id
                                    .toString(),
                              ));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(

                                  content:
                                  Text("ID copied to clipboard!",style: TextStyle(color: Colors.grey),),
                                  duration: Duration(seconds: 1),
                                  backgroundColor: Colors.white,
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            child: Padding(
                              padding: EdgeInsets.only(left: 8),
                              child: Icon(Icons.copy,
                                  size: 18, color: Colors.grey),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) => Container(
                height: 1,
                color: Colors.grey,
                width: double.infinity,
              ),
              itemCount: cubit.getUsersModel!.users.length,
            ),
          );
        });
  }
}
