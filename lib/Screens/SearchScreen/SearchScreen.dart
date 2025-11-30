import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rest_apis/AppCubit/SearchCubit/SearchCubit.dart';
import 'package:rest_apis/AppCubit/SearchCubit/SearchState.dart';
import 'package:rest_apis/AppCubit/ShopCubit.dart';
import 'package:rest_apis/AppCubit/ShopStates.dart';
import 'package:rest_apis/models/SearchModel.dart';

import '../../Themes/AppThemes.dart';

class Searchscreen extends StatelessWidget {
  const Searchscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SearchCubit, SearchStates>(
      builder: (context, state) {
        var cubit = SearchCubit.get(context);

        return Scaffold(
          appBar: AppBar(title: Text("SEARCH SCREEN")),
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                TextFormField(
                  decoration: InputDecoration(label: Text("Search"),border:OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                  controller: cubit.searchController,
                  onFieldSubmitted: (value) {
                    cubit.getSearchData(value: cubit.searchController.text);
                  },
                ),
                SizedBox(height: 10),
                Expanded(
                  child: () {
                    // 1. Loading
                    if (state is ShopGetSearchLoadingState) {
                      return Center(child: CircularProgressIndicator());
                    }

                    // 2. No data yet (first open) or no results
                    if (cubit.searchModel == null ||
                        cubit.searchModel!.products.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search, size: 80, color: Colors.grey),
                            SizedBox(height: 16),
                            Text(
                              cubit.searchController.text.isEmpty
                                  ? "Type to search"
                                  : "No products found",
                              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      );
                    }

                    // 3. Success → show your GridView (exactly as you wrote it)
                    return GridView.builder(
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
                                    "${cubit.searchModel!.products[index].images[0]}"),
                              ),
                              if (cubit.searchModel!.products[index]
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
                            "${cubit.searchModel!.products[index].title}",
                            overflow: TextOverflow.ellipsis,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: Row(
                              children: [
                                Text(
                                  "${getFinalPrice(cubit.searchModel!.products[index])}\$",
                                  style: TextStyle(color: defaultColor),
                                ),
                                SizedBox(width: 5),
                                Expanded(
                                  child: Text(
                                    "${cubit.searchModel!.products[index].price}\$",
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
                                    "${cubit.searchModel!.products[index].rating}"),
                              ],
                            ),
                          )
                        ],
                      ),
                      itemCount: cubit.searchModel!.products.length,
                    );
                  }(),
                ),
              ],
            ),
          ),
        );
      },
      listener: (context, state) {},
    );
  }

  String getFinalPrice(SearchDataModel model) {
    final discount = model.discountPercentage ?? 0.0;
    final discountedPrice = model.price - (model.price * discount / 100);
    return discountedPrice.toStringAsFixed(2);
  }
}