import 'package:shared_preferences/shared_preferences.dart';

class  CacheHelper{
  static late  SharedPreferences sharedPreferences;
  static initCache() async{
    sharedPreferences=await SharedPreferences.getInstance();
  }
  static bool? getBoolean({
    required String key,
  }){
    return  sharedPreferences!.getBool(key);
  }
  static void setBoolean({
    required String key,
    required bool value,
  }){
    sharedPreferences.setBool(key, value);
  }
  static Future<bool> putData({
    required String key,
   required dynamic value,
}){
    if(value is bool){
      return sharedPreferences.setBool(key, value);

    }
    if(value is int){
      return sharedPreferences.setInt(key, value);

    }
    if(value is String){
     return sharedPreferences.setString(key, value);
    }
    else{
      return sharedPreferences.setDouble(key, value);
    }
  }
  static dynamic getData({ required String key,}){
    return sharedPreferences.get(key);
  }
  static Future<bool> removeData({required String key}){
  return sharedPreferences.remove(key);
  }
}