import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_apis/AppCubit/SearchCubit/SearchState.dart';
import 'package:rest_apis/Network/EndPoints.dart';
import 'package:rest_apis/models/SearchModel.dart';

import '../../Constants/Constants.dart';
import '../../Network/DioHelper.dart';

class SearchCubit extends Cubit<SearchStates>{
  SearchCubit():super(SearchInitState());
 static SearchCubit get(context)=>BlocProvider.of(context);

  var searchController=TextEditingController();

  SearchModel? searchModel;

  void getSearchData({required String value}){
     searchModel=null;
    emit(ShopGetSearchLoadingState());

    DioHelper.getData(url: SEARCH,query: {
      "q":value
    }).then((value){
      searchModel=SearchModel.fromJson(value.data);
      emit(ShopGetSearchSuccessState());
    }).catchError((error){
      print("${error.toString()}");
      emit(ShopGetSearchErrorState());
    });
  }

}