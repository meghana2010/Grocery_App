import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:practice_app/features/cart/bloc/cart_bloc.dart';

import 'package:practice_app/features/home/model/home_product_details.dart';

class CartProductTile extends StatelessWidget {
  final ProductDetails productDetails;
  
   CartProductTile({
    super.key,
    required this.productDetails, required this.cartBloc,   
  });
  final CartBloc cartBloc;
  
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
      border: BoxBorder.all(color: Colors.black),
      borderRadius: BorderRadius.circular(10),),
      child: Column(
      
        children: [
          Container(
            height: 100,
            width: double.maxFinite,
            decoration: BoxDecoration(
              
              image: DecorationImage(fit: BoxFit.cover,
                image: NetworkImage(productDetails.image))
              
            ),
          ),
          SizedBox(height: 10,),
          Row(
            children: [
              Text(productDetails.name,style: GoogleFonts.lato(fontSize: 15,fontWeight: FontWeight.bold),),
            ],
          ),
        
          Row(
            children: [
              Text("units:"+productDetails.unit,style: GoogleFonts.lato(fontSize: 15,fontWeight: FontWeight.bold),),
            ],
          ) ,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("\$"+productDetails.price.toString(),style: GoogleFonts.lato(fontSize: 15,fontWeight: FontWeight.bold),),
                  Row(
                    children: [
              //         IconButton(onPressed: (){
              //   // cartBloc.add(CartSuccess(CartItems: CartItems);
              //   // );
                
              // }, icon: Icon(Icons.favorite_border)),
              IconButton(onPressed: (){
                cartBloc.add(CartRemoveProduct(
                  productDetails: productDetails
                ));
              }, icon: Icon(Icons.shopping_cart,color: Colors.black,))
                    ],
                  )
                ],
              ) 
            ],
      ),
    );
  }
}