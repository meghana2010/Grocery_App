import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocConsumer;
import 'package:google_fonts/google_fonts.dart';
import 'package:practice_app/features/cart/bloc/cart_bloc.dart';
import 'package:practice_app/features/cart/ui/grocery_tile.dart';

class Cart extends StatefulWidget {
  Cart({super.key,});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  final CartBloc cartBloc = CartBloc();
  @override
  void initState() {
    cartBloc.add(CartInitalEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cart',style: GoogleFonts.lato(fontSize: 25,fontWeight: FontWeight.bold))),
      body: BlocConsumer<CartBloc, CartState>(
        bloc: cartBloc,
        listenWhen: (previous, current) => current is CartActionState,
        buildWhen: (previous, current) => current is! CartActionState,
        listener: (context, state) {
          if(state is CartRemoveProductClicked){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Cart Item removed')));
          }
          
        },
        builder: (context, state) {
          switch (state.runtimeType){
            case CartSuccess:
            final SuccessState=state as CartSuccess;
            return  ListView.builder(itemCount: SuccessState.CartItems.length,
            itemBuilder:(context ,index){
          
            return CartProductTile(
              cartBloc: cartBloc,
              productDetails: SuccessState.CartItems[index]);
          });
          default:
          }
          return Container();
          
        },
        
      ),
    );
  }
}
