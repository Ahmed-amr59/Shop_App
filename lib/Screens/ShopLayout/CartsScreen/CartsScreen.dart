import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_apis/AppCubit/ShopCubit.dart';
import 'package:rest_apis/AppCubit/ShopStates.dart';
import 'package:rest_apis/models/getCarts.dart';

import '../../../Themes/AppThemes.dart';

class CartsScreen extends StatelessWidget {
  const CartsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit,ShopStates>(
      listener: (context,state){},
      builder: (context,state){
        var cubit=ShopCubit.get(context);
        if (state is ShopGetUserCartsLoadingState ) {
          return const Center(child: CircularProgressIndicator());
        }
         else if( cubit.getUserCartsResponse == null ||
            cubit.getUserCartsResponse!.carts.isEmpty ||
            cubit.getUserCartsResponse!.carts[0].products.isEmpty)
          return Center(child:Column(mainAxisAlignment: MainAxisAlignment.center,
            children: [
            Text("There is no items In the Cart"),
            Icon(Icons.remove_shopping_cart_rounded,size: 200,color: Colors.grey[400],)
          ],));
        else
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: GridView.builder(
            physics: BouncingScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1 / 1.3),
            itemBuilder: (context, index) => Column(
              children: [
                Stack(
                  alignment: Alignment.bottomLeft,
                  children: [
                    Image(
                      image: NetworkImage(
                          "${cubit.getUserCartsResponse!.carts[0].products[index].thumbnail}"),
                    ),
                    if (cubit.getUserCartsResponse!.carts[0].products[index]
                        .discountPercentage !=
                        0)
                      Container(
                        decoration:
                        BoxDecoration(color: Colors.deepOrange),
                        child: Text(
                          "Discount",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                  ],
                ),
                Text(
                  "${cubit.getUserCartsResponse!.carts[0].products[index].title}",
                  overflow: TextOverflow.ellipsis,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Row(
                    children: [
                      Text(
                        "${getFinalPrice(cubit.getUserCartsResponse!.carts[0].products[index])}\$",
                        style: TextStyle(color: defaultColor),
                      ),
                      SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          "${cubit.getUserCartsResponse!.carts[0].products[index].price}\$",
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
                      Text(
                          "${cubit.getUserCartsResponse!.carts[0].products[index].rating}"),
                    ],
                  ),
                )
              ],
            ),
            itemCount: cubit.getUserCartsResponse!.carts[0].products.length,
          ),
        );
      },
    );
  }

  String getFinalPrice(GetUserCartDataModel model) {
    final discount = model.discountPercentage ?? 0.0;
    final discountedPrice = model.price - (model.price * discount / 100);
    return discountedPrice.toStringAsFixed(2);
  }
}
