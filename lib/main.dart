import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_apis/AppCubit/LoginCubit.dart';
import 'package:rest_apis/AppCubit/ProductInfoCubit/ProductInfoCubit.dart';
import 'package:rest_apis/AppCubit/SearchCubit/SearchCubit.dart';
import 'package:rest_apis/AppCubit/ShopCubit.dart';
import 'package:rest_apis/Network/DioHelper.dart';
import 'package:rest_apis/Screens/LoginScreen/LoginScreen.dart';
import 'package:rest_apis/Screens/On_boarding/On_boarding.dart';
import 'package:rest_apis/Screens/ShopLayout/ShopLayout.dart';
import 'package:rest_apis/SharedPreferences/SharedPreferences.dart';
import 'package:rest_apis/Themes/AppThemes.dart';

import 'AppCubit/BlocObserver.dart';
import 'Constants/Constants.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  DioHelper.initialDio();
 await CacheHelper.initCache();
  Bloc.observer = MyBlocObserver();
 late Widget widget;
  bool? onBoarding=CacheHelper.getData(key: "onBoarding");
   TokenManager.token=CacheHelper.getData(key: "token");
   TokenManager.id=CacheHelper.getData(key: "userId");
  print("Loaded Token on start => ${TokenManager.token}");
  print("Loaded id on start => ${TokenManager.id}");
  if(onBoarding!=null){
    if(TokenManager.token!=null){
      widget=Shoplayout();
    }else{
      widget=Loginscreen();
    }
  }
  else{
    widget=OnBoarding();
  }
  runApp( MyApp(startWidget:widget));
}

class MyApp extends StatelessWidget {
  final Widget startWidget;

   MyApp({required this.startWidget});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: [
      BlocProvider(create: (context)=>LoginCubit(),),
      BlocProvider(create: (context)=>SearchCubit(),),
      BlocProvider(create: (context)=>ProductInfoCubit(),),
      BlocProvider(create: (context)=>ShopCubit()..getProductsData()..getCategoriesData()),
    ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme:LightTheme,
        darkTheme: DarkTheme,
        themeMode:ThemeMode.light,
        home:startWidget ,
      ),
    );
  }
}
