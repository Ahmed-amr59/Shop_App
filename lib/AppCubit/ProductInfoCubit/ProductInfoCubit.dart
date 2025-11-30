import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_apis/AppCubit/ProductInfoCubit/ProductInfoStates.dart';
import 'package:rest_apis/Network/DioHelper.dart';
import 'package:rest_apis/Network/EndPoints.dart';

class ProductInfoCubit extends Cubit<ProductInfoStates>{

  ProductInfoCubit():super(InitialProductInfoState());
  static ProductInfoCubit get(context)=>BlocProvider.of(context);

  void addToCart({
    required int? userId,
    required List<Map<String,dynamic>>? product,
}){
    DioHelper.postData(url: ADD_TO_CART, data: {
      "userId":userId,
      "products":product,
    }).then((value){

      emit(ProductInfoAddToCartSuccessState());
    }).catchError((error){
      emit(ProductInfoAddToCartErrorState());
    });
  }

  int counter=0;
  void addPiece(){
counter ++;
emit(ProductInfoAddPieceState());
  }
  void removePiece(){
    if(counter>0)
counter --;
    else
      counter=0;
emit(ProductInfoRemovePieceState());
  }
}