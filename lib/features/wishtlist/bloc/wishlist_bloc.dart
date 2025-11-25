import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:practice_app/data/cart_items.dart';
import 'package:practice_app/data/wishlist_items.dart';
import 'package:practice_app/features/home/model/home_product_details.dart';


part 'wishlist_event.dart';
part 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  WishlistBloc() : super(WishlistInitial()) {
    on<WishlistInitalEvent>(wishlistInitalEvent);
   on<WishlistRemoveProduct>(wishlistRemoveProduct);
   on<AddToCartFromWishlistEvent>(addToCartFromWishlistEvent);
  }

  

  FutureOr<void> wishlistInitalEvent(WishlistInitalEvent event, Emitter<WishlistState> emit) {
    emit(WishlistSuccess(WishlistItems:WishlistItems ));
  }

  FutureOr<void> wishlistRemoveProduct(WishlistRemoveProduct event, Emitter<WishlistState> emit) {
     WishlistItems.remove(event.productDetails);
    emit(WishlistSuccess(WishlistItems: WishlistItems));
    emit(WishlistItemRemovedClicked()); 
  }

  FutureOr<void> addToCartFromWishlistEvent(AddToCartFromWishlistEvent event, Emitter<WishlistState> emit) {
    CartItems.add(event.product);
      emit(CartItemAdded());
      
  }
}
