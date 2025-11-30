import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_apis/AppCubit/ShopCubit.dart';
import 'package:rest_apis/AppCubit/ShopStates.dart';
import 'package:rest_apis/Screens/ShopLayout/CategoriesScreen/CategoriesScreen.dart';
import 'package:rest_apis/Themes/AppThemes.dart';
import 'package:rest_apis/models/ProductsModel.dart';

import '../../ProductInfo/ProductInfoScreen.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit, ShopStates>(
      builder: (context, state) {
        var cubit = ShopCubit.get(context);
        if (cubit.productsModel == null ||
            cubit.productsCategoriesModel == null) {
          return Center(
            child: CircularProgressIndicator(color: defaultColor),
          );
        }
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CarouselSlider(
                  items: ShopCubit.get(context)
                      .productsModel!
                      .products
                      .map((e) => Image(
                            image: NetworkImage("${e.images[0]}"),
                          ))
                      .toList(),
                  options: CarouselOptions(
                    aspectRatio: 16 / 9,
                    viewportFraction: 0.8,
                    initialPage: 0,
                    height: 200,
                    enableInfiniteScroll: true,
                    reverse: false,
                    autoPlay: true,
                    autoPlayInterval: Duration(seconds: 3),
                    autoPlayAnimationDuration: Duration(milliseconds: 800),
                    autoPlayCurve: Curves.fastOutSlowIn,
                    enlargeCenterPage: true,
                    enlargeFactor: 0.3,
                    scrollDirection: Axis.horizontal,
                  )),
              SizedBox(
                height: 10,
              ),
              Text(
                "Categories",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              Container(
                height: 50,
                child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return TextButton(
                        onPressed: () {
                          cubit
                              .getProductsCategoryData(
                                  slug: cubit.productsCategoriesModel!
                                          .categories[index].slug ??
                                      "")
                              .then((value) {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => CategoriesScreen(
                                          title: cubit
                                              .productsCategoriesModel!
                                              .categories[index]
                                              .slug,
                                        )));
                          }).catchError((error) {
                            print("${error.toString()}");
                          });
                        },
                        child: Text(
                          "${cubit.productsCategoriesModel!.categories[index].name}",
                          style: TextStyle(
                              color: defaultColor,
                              fontWeight: FontWeight.w800,fontSize: 20,fontFamily: "shopfont"),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(
                        width: 15,
                      );
                    },
                    itemCount:
                        cubit.productsCategoriesModel!.categories.length),
              ),
              Text(
                "Items",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              Expanded(
                child: GridView.builder(
                  physics: BouncingScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1 / 1.3),
                  itemBuilder: (context, index) => InkWell(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Productinfoscreen(model: cubit.productsModel!.products[index],)));
                    },
                    child: Column(
                      children: [
                        Stack(
                          alignment: Alignment.bottomLeft,
                          children: [
                            Image(
                              image: NetworkImage(
                                  "${cubit.productsModel!.products[index].images[0]}"),
                            ),
                            if (cubit.productsModel!.products[index]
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
                          "${cubit.productsModel!.products[index].title}",
                          overflow: TextOverflow.ellipsis,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          child: Row(
                            children: [
                              Text(
                                "${getFinalPrice(cubit.productsModel!.products[index])}\$",
                                style: TextStyle(color: defaultColor),
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Expanded(
                                child: Text(
                                  "${cubit.productsModel!.products[index].price}\$",
                                  style: TextStyle(
                                      color: Colors.grey,
                                      overflow: TextOverflow.ellipsis,
                                      decoration: TextDecoration.lineThrough),
                                ),
                              ),
                              Spacer(),
                              Icon(
                                Icons.star,
                                color: Colors.yellow,
                              ),
                              Text(
                                  "${cubit.productsModel!.products[index].rating}"),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  itemCount: cubit.productsModel!.products.length,
                ),
              ),
            ],
          ),
        );
      },
      listener: (context, state) {},
    );
  }

  String getFinalPrice(ProductsDataModel model) {
    final discount = model.discountPercentage ?? 0.0;
    final discountedPrice = model.price - (model.price * discount / 100);
    return discountedPrice.toStringAsFixed(2);
  }
}
