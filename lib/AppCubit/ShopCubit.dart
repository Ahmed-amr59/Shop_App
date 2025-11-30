import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_apis/Constants/Constants.dart';
import 'package:rest_apis/Network/DioHelper.dart';
import 'package:rest_apis/Network/EndPoints.dart';
import 'package:rest_apis/Screens/ShopLayout/CategoriesScreen/CategoriesScreen.dart';
import 'package:rest_apis/Screens/ShopLayout/ProductsScreen/ProductsScreen.dart';

import 'package:rest_apis/models/AllProductsCategoryModel.dart';
import 'package:rest_apis/models/GetProductsCategoriesModel.dart';
import 'package:rest_apis/models/ProductsModel.dart';
import 'package:rest_apis/models/ProfileModel.dart';
import 'package:rest_apis/models/getCarts.dart';

import '../Screens/ShopLayout/CartsScreen/CartsScreen.dart';
import '../Screens/ShopLayout/ProfileScreen/ProfileScreen.dart';
import '../SharedPreferences/SharedPreferences.dart';
import 'ShopStates.dart';

class ShopCubit extends Cubit<ShopStates>{
  ShopCubit():super(InitialShopState());
 static ShopCubit get(context) => BlocProvider.of(context);
 int currentIndex=0;
 List<Widget>shopLayoutScreens=[
   ProductsScreen(),
   CartsScreen(),
   ProfileScreen(),
 ];
 void changeBottomNavBar(int index){
   currentIndex=index;
   if (index == 2) { // or however your Profile tab is indexed
     // if (profileModel == null) { // ← Prevent refetching every tap
       getProfileData();
     // }
   }
   if(index==1){
     getUserCartsData();
   }
   emit(ChangeBottomNavBarState());
 }
  ProductsModel? productsModel;
 void getProductsData(){
  DioHelper.getData(url: PRODUCTS).then((value){
    productsModel=ProductsModel.fromJson(value.data);
    emit(ShopGetProductsSuccessState());
    // print(value.data);
  }).catchError((error){
    print("${error.toString()}");
    emit(ShopGetProductsErrorState());
  });
 }

 AllProductsCategoryModel? allProductsCategoryModel;
  Future getProductsCategoryData({required String slug}){
    emit(ShopGetAllProductCategoryLoadingState());
 return DioHelper.getData(url: ALL_PRODUCTS_CATEGORY+slug).then((value){
    allProductsCategoryModel=AllProductsCategoryModel.fromJson(value.data);
    emit(ShopGetAllProductCategorySuccessState());
    // print(value.data);
  }).catchError((error){
    print("${error.toString()}");
    emit(ShopGetAllProductCategoryErrorState());
  });
 }

 ProductsCategoriesModel? productsCategoriesModel;
 void getCategoriesData(){
 DioHelper.getData(url: CATEGORIES).then((value){
     productsCategoriesModel=ProductsCategoriesModel.fromJson(value.data);
     print(productsCategoriesModel!.categories[0].name);
     emit(ShopGetCategoriesSuccessState());
     // print(value.data);
   }).catchError((error){
     print("${error.toString()}");
     emit(ShopGetCategoriesErrorState());
   });
 }

// In ShopCubit.dart
  GetUserCartsResponse? getUserCartsResponse;

  void getUserCartsData() {
    emit(ShopGetUserCartsLoadingState());

    DioHelper.getData(url: GET_CARTS+TokenManager.id.toString()).then((value) {
      getUserCartsResponse = GetUserCartsResponse.fromJson(value.data);
      emit(ShopGetUserCartsSuccessState());
    }).catchError((error) {
      print("Error: $error");
      emit(ShopGetUserCartsErrorState());
    });
  }

 ProfileModel? profileModel;
 void getProfileData(){

 DioHelper.getData(url: PROFILE,token:TokenManager.token).then((value){
   print(TokenManager.token);
     profileModel=ProfileModel.fromJson(value.data);
     print(profileModel!.username);
     emit(ShopGetProfileSuccessState());
     // print(value.data);
   }).catchError((error){
     print("${error.toString()}");
     emit(ShopGetProfileErrorState());
   });
 }

}