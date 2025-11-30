import 'package:dio/dio.dart';

class DioHelper {
  static Dio dio = Dio();
  static void initialDio() {
    dio = Dio(BaseOptions(
      baseUrl: "https://dummyjson.com/",
      // headers: {
      //   "Content-Type": "application/json",
      // },
      receiveDataWhenStatusError: true,
    ));
  }

  static Future<Response<dynamic>> postData({
    required String url,
    required Map<String, dynamic> data,
  }) {
    return dio.post(url, data: data,);
  }




  static Future<Response<dynamic>> getData({
    required String url,
     String? token,
    Map<String,dynamic>? query,
}){
    dio.options.headers={
      "Content-Type": "application/json",
      "Authorization":token,
    };

   return dio.get(url,queryParameters: query);
  }
}
