import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_apis/AppCubit/ShopCubit.dart';
import 'package:rest_apis/AppCubit/ShopStates.dart';
import 'package:rest_apis/Screens/LoginScreen/LoginScreen.dart';
import 'package:rest_apis/Screens/SearchScreen/SearchScreen.dart';
import 'package:rest_apis/SharedPreferences/SharedPreferences.dart';

class Shoplayout extends StatelessWidget {
  const Shoplayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit, ShopStates>(
      builder: (context, state) {
        var cubit = ShopCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            title: Text("AhmedShop"),
            actions: [
              IconButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context )=>Searchscreen()));
              }, icon: Icon(Icons.search)),
            ],
          ),
          body: cubit.shopLayoutScreens[cubit.currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.shopping_cart), label: "Carts"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.person), label: "Profile"),
            ],
            onTap: (index) {
              cubit.changeBottomNavBar(index);
            },
            currentIndex: cubit.currentIndex,
          ),
        );
      },
      listener: (context, state) {},
    );
  }
}
