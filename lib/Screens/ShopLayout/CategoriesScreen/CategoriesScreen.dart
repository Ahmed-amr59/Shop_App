import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_apis/AppCubit/ShopCubit.dart';
import 'package:rest_apis/AppCubit/ShopStates.dart';
import 'package:rest_apis/Screens/ProductInfo/ProductInfoScreen.dart';
import 'package:rest_apis/models/AllProductsCategoryModel.dart';

import '../../../Constants/Constants.dart';
import '../../../Themes/AppThemes.dart';

class CategoriesScreen extends StatelessWidget {
 final  String? title;
   CategoriesScreen({super.key,this.title});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit,ShopStates>(
      listener:(context,state){} ,
      builder: (context,state){
        var cubit=ShopCubit.get(context);
        final isLoading = state is ShopGetAllProductCategoryLoadingState ||
            cubit.allProductsCategoryModel == null;
        return Scaffold(
          appBar: AppBar(
            title: Text("${title}"),
            leading: IconButton(onPressed: (){
            Navigator.pop(context);
          }, icon: Icon(Icons.arrow_back_ios_new)),),
          body:isLoading?Center(child: CircularProgressIndicator(),): Column(children: [
            Expanded(
              child:
                 GridView.builder(
                  physics: BouncingScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1 / 1.3),
                  itemBuilder: (context, index) => InkWell(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Productinfoscreen(model: cubit.allProductsCategoryModel!.products[index],)));
                    },
                    child: Column(
                      children: [
                        Stack(
                          alignment: Alignment.bottomLeft,
                          children: [
                            Image(
                              image: NetworkImage(
                                  "${cubit.allProductsCategoryModel!.products[index].images[0]}"),
                            ),
                            if (cubit.allProductsCategoryModel!.products[index]
                                .discountPercentage !=
                                0)
                              Container(
                                decoration: BoxDecoration(color: Colors.deepOrange),
                                child: Text(
                                  "Discount",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                          ],
                        ),
                        Text(
                          "${cubit.allProductsCategoryModel!.products[index].title}",
                          overflow: TextOverflow.ellipsis,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Row(
                            children: [
                              Text(
                                "${getFinalPrice(cubit.allProductsCategoryModel!.products[index])}\$",
                                style: TextStyle(color: defaultColor),
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Expanded(
                                child: Text(
                                  "${cubit.allProductsCategoryModel!.products[index].price}\$",
                                  style: TextStyle(
                                      color: Colors.grey,
                                      decoration: TextDecoration.lineThrough,overflow: TextOverflow.ellipsis),
                                ),
                              ),
                              Spacer(),
                              Icon(
                                Icons.star,
                                color: Colors.yellow,
                              ),
                              Text(
                                  "${cubit.allProductsCategoryModel!.products[index].rating}"),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  itemCount: cubit.allProductsCategoryModel!.products.length,
                ),
            ),
          ],),
        );
      },

    );
  }
  String getFinalPrice(AllProductsCategoryDataModel model) {
    final discount = model.discountPercentage ?? 0.0;
    final discountedPrice = model.price - (model.price * discount / 100);
    return discountedPrice.toStringAsFixed(2);
  }
}
