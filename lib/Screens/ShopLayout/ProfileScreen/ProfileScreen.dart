import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_apis/AppCubit/ShopCubit.dart';
import 'package:rest_apis/AppCubit/ShopStates.dart';
import 'package:rest_apis/Themes/AppThemes.dart';

import '../../../SharedPreferences/SharedPreferences.dart';
import '../../LoginScreen/LoginScreen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit, ShopStates>(
        builder: (context, state) {
          var cubit = ShopCubit.get(context);
          if (ShopCubit.get(context).profileModel == null)
            return Center(
                child: CircularProgressIndicator(
              color: defaultColor,
            ));
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Image(image: NetworkImage("${cubit.profileModel!.image}")),
                    Text("id: ${cubit.profileModel!.id}"),
                  ],
                ),
                SizedBox(
                  width: 20,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    buildInfo(
                        field: "FirstName",
                        Stringvalue: cubit.profileModel!.firstName),
                    SizedBox(
                      height: 20,
                    ),
                    buildInfo(
                        field: "LastName",
                        Stringvalue: cubit.profileModel!.lastName),
                    SizedBox(
                      height: 20,
                    ),
                    buildInfo(field: "Age", Intvalue: cubit.profileModel!.age),
                    SizedBox(
                      height: 20,
                    ),
                    buildInfo(
                        field: "Email", Stringvalue: cubit.profileModel!.email),
                    SizedBox(
                      height: 20,
                    ),
                    buildInfo(
                        field: "Phone", Stringvalue: cubit.profileModel!.phone),
                    SizedBox(
                      height: 20,
                    ),
                    buildInfo(
                        field: "Country",
                        Stringvalue: cubit.profileModel!.country),
                    SizedBox(
                      height: 20,
                    ),
                    buildInfo(
                        field: "UserName",
                        Stringvalue: cubit.profileModel!.username),
                    SizedBox(
                      height: 20,
                    ),
                    buildInfo(
                        field: "Password",
                        Stringvalue: cubit.profileModel!.password),
                  ],
                ),
                SizedBox(
                  height: 60,
                ),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(color: defaultColor),
                  child: MaterialButton(
                    onPressed: () {
                      showDialog(
                          context: context,
                          builder: (context) => AlertDialog.adaptive(
                                actions: [
                                  IconButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      icon: Text(
                                        "NO",
                                        style:
                                            TextStyle(color: Colors.grey[500]),
                                      )),
                                  IconButton(
                                      onPressed: () {
                                        CacheHelper.removeData(key: "token").then((value){
                                          Navigator.pushAndRemoveUntil(
                                              context,
                                              MaterialPageRoute(builder: (context) => Loginscreen()),
                                                  (route) => false);
                                        }).catchError((error){
                                          print("${error.toString()}");
                                        });
                                      },
                                      icon: Text(
                                        "YES",
                                        style: TextStyle(color: Colors.red),
                                      )),
                                ],
                            actionsAlignment: MainAxisAlignment.spaceBetween,
                            content: Text("Are You Sure to Log out",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
                            shadowColor:defaultColor.withOpacity(.5),
                            
                              ));
                    },
                    child: Text(
                      "Log out",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        listener: (context, state) {});
  }

  Widget buildInfo(
      {required String field, String? Stringvalue, int? Intvalue}) {
    return Row(
      children: [
        Text(
          "${field}: ",
          style: TextStyle(color: Colors.blue, overflow: TextOverflow.ellipsis),
        ),
        Text(
          "${Stringvalue ?? Intvalue}",
          style: TextStyle(
            overflow: TextOverflow.ellipsis,
          ),
          maxLines: 1,
        ),
      ],
    );
  }
}
