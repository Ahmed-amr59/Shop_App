import 'package:flutter/material.dart';

import '../Screens/LoginScreen/LoginScreen.dart';
import '../SharedPreferences/SharedPreferences.dart';

class TokenManager {
  static String? token;
  static int? id;
}
Widget logout(context)=>  TextButton(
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
    child: Text("Log Out"));
