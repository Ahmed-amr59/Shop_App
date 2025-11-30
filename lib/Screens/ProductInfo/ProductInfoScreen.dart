import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_apis/AppCubit/LoginCubit.dart';
import 'package:rest_apis/AppCubit/ProductInfoCubit/ProductInfoCubit.dart';
import 'package:rest_apis/AppCubit/ProductInfoCubit/ProductInfoStates.dart';
import 'package:rest_apis/Constants/Constants.dart';
import 'package:rest_apis/models/LoginModel.dart';
import 'package:rest_apis/models/ProductBase.dart';

import '../../Themes/AppThemes.dart';
import '../../models/ProductsModel.dart';

class Productinfoscreen extends StatelessWidget {
  final ProductBase model;
  const Productinfoscreen({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductInfoCubit, ProductInfoStates>(
      listener: (context, state) {
        if(state is ProductInfoAddToCartSuccessState){
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content:
            Text("${model.title} is added To Cart"),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            closeIconColor: Colors.white,
            showCloseIcon: true,
          ),

          );
        }
      },
      builder: (context, state) {
        var cubit = ProductInfoCubit.get(context);
        return Scaffold(
          appBar: AppBar(
            title: Text("Product Info"),
          ),
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.topLeft,
                  children: [
                    Image(
                      image: NetworkImage("${model.images[0]}"),
                    ),
                    if (model.discountPercentage != 0)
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
                  "${model.title}",
                  style: Theme.of(context).textTheme.bodyLarge,
                  overflow: TextOverflow.ellipsis,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Row(
                    children: [
                      Text(
                        "${getFinalPrice(model)}\$",
                        style: TextStyle(color: defaultColor),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: Text(
                          "${model.price}\$",
                          style: TextStyle(
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                              overflow: TextOverflow.ellipsis),
                        ),
                      ),
                      Spacer(),
                      Icon(
                        Icons.star,
                        color: Colors.yellow,
                      ),
                      Text("${model.rating}"),
                    ],
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${cubit.counter}",
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                            color: Colors.green,
                            fontSize: 40,
                          ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      "Pieces",
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      backgroundColor: defaultColor,
                      child: IconButton(
                        icon: Icon(
                          Icons.remove,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          cubit.removePiece();
                        },
                      ),
                      radius: 30,
                    ),
                    SizedBox(
                      width: 50,
                    ),
                    CircleAvatar(
                      backgroundColor: defaultColor,
                      child: IconButton(
                        icon: Icon(
                          Icons.add,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          cubit.addPiece();
                        },
                      ),
                      radius: 30,
                    ),
                  ],
                ),
                SizedBox(
                  height: 25,
                ),
                Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: defaultColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: MaterialButton(
                      onPressed: () {
                        cubit.addToCart(
                            userId: TokenManager.id,
                            product: [
                              {
                                "id": model.id,
                                "quantity": cubit.counter,
                              }
                            ]);
                      },
                      child: Text(
                        "ADD To Cart",
                        style: TextStyle(color: Colors.white),
                      ),
                    )),
              ],
            ),
          ),
        );
      },
    );
  }

  String getFinalPrice(ProductBase model) {
    final discount = model.discountPercentage ?? 0.0;
    final discountedPrice = model.price - (model.price * discount / 100);
    return discountedPrice.toStringAsFixed(2);
  }
}
