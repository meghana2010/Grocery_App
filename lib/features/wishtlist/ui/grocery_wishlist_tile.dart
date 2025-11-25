import 'package:flutter/material.dart';
import 'package:practice_app/features/cart/bloc/cart_bloc.dart';

import 'package:practice_app/features/home/bloc/home_bloc.dart';

import 'package:practice_app/features/home/model/home_product_details.dart';
import 'package:practice_app/features/wishtlist/bloc/wishlist_bloc.dart';

class WishlistProductTile extends StatelessWidget {
  final ProductDetails productDetails;

  final WishlistBloc wishlistBloc;
  final CartBloc cartBloc;
  final HomeBloc homeBloc;

  const WishlistProductTile({
    super.key,
    required this.productDetails,
    required this.wishlistBloc,
    required this.cartBloc,
    required this.homeBloc
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Container(
            height: 200,
            width: double.maxFinite,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(productDetails.image),
              ),
            ),
          ),
          SizedBox(height: 10),
          Row(children: [Text(productDetails.name)]),

          Row(children: [Text("units:" + productDetails.unit)]),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("\$" + productDetails.price.toString()),
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      // cartBloc.add(CartSuccess(CartItems: CartItems);
                      // );
                      wishlistBloc.add(
                        WishlistRemoveProduct(productDetails: productDetails),
                      );
                    },
                    icon: Icon(Icons.favorite,color: Colors.red,),
                  ),
                  IconButton(
                    onPressed: () {
                      wishlistBloc.add(AddToCartFromWishlistEvent(product: productDetails));
                    },
                    icon: Icon(Icons.shopping_cart_checkout_rounded),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
