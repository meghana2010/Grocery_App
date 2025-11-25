import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:practice_app/features/home/bloc/home_bloc.dart';
import 'package:practice_app/features/home/model/home_product_details.dart';

class HomeProductTile extends StatelessWidget {
  final ProductDetails productDetails;
  final HomeBloc homeBloc;
  
    HomeProductTile({
    super.key,
    required this.productDetails, required this.homeBloc,   
  });
  
  

  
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
            height: 70,
            width: double.maxFinite,
            decoration: BoxDecoration(
               borderRadius: BorderRadius.circular(10),
              image: DecorationImage(fit: BoxFit.fill,
                image: NetworkImage(productDetails.image))
              
            ),
          ),
          SizedBox(height: 10,),
          Row(
            children: [
              Text(productDetails.name,style: GoogleFonts.lato(fontSize: 12,fontWeight: FontWeight.bold),),
            ],
          ),
        
          Row(
            children: [
              Text("units:"+productDetails.unit,style: GoogleFonts.lato(fontSize: 12,fontWeight: FontWeight.bold),),
            ],
          ) ,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text("\$"+productDetails.price.toString(),style: GoogleFonts.lato(fontSize: 11,fontWeight: FontWeight.bold),),
                  Row(
                    children: [
                      IconButton(onPressed: (){
                homeBloc.add(HomewishlistEvent(
                  clickedItems: productDetails
                ));
                
              }, icon: Icon(Icons.favorite_border),iconSize: 20,),
              IconButton(onPressed: (){
                print('.......cart:.........');
                homeBloc.add(HomecartEvent(
                  
                  clickedItems: productDetails
                ));
              }, icon: Icon(Icons.shopping_cart_checkout_outlined),iconSize: 20,)
                    ],
                  )
                ],
              ) 
            ],
      ),
    );
  }
}