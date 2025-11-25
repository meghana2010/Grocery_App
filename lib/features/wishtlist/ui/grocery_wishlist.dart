import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocConsumer;
import 'package:practice_app/features/cart/bloc/cart_bloc.dart';


import 'package:practice_app/features/home/bloc/home_bloc.dart';

import 'package:practice_app/features/wishtlist/bloc/wishlist_bloc.dart';
import 'package:practice_app/features/wishtlist/ui/grocery_wishlist_tile.dart';

class Wishlist extends StatefulWidget {
  Wishlist({super.key,});

  @override
  State<Wishlist> createState() => _WishlistState();
}

class _WishlistState extends State<Wishlist> {
  final WishlistBloc wishlistBloc = WishlistBloc();
  final CartBloc cartBloc=CartBloc();
  @override
  void initState() {
    wishlistBloc.add(WishlistInitalEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Wishlist')),
      body: BlocConsumer<WishlistBloc, WishlistState>(
        bloc: wishlistBloc,
        listenWhen: (previous, current) => current is WishlistActionState,
        buildWhen: (previous, current) => current is! WishlistActionState,
        listener: (context, state) {
          if(state is WishlistItemRemovedClicked){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Wishlist Item removed')));
          }if(state is CartItemAdded ){
            
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Cart Item added')));
          
          }
          
        },
        builder: (context, state) {
          switch (state.runtimeType){
            case WishlistSuccess:
            final SuccessState=state as WishlistSuccess;
            return  ListView.builder(itemCount: SuccessState.WishlistItems.length,
            itemBuilder:(context ,index){
          
            return WishlistProductTile(
              wishlistBloc: wishlistBloc,
              cartBloc: cartBloc,
              productDetails: SuccessState.WishlistItems[index], homeBloc: HomeBloc(),);
          });
          default:
          }
          return Container();
          
        },
        
      ),
    );
  }
}
