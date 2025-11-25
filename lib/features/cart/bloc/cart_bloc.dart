import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:practice_app/data/cart_items.dart';
import 'package:practice_app/features/home/model/home_product_details.dart' show ProductDetails;

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInitial()) {
   on<CartInitalEvent>(cartInitalEvent);
   on<CartRemoveProduct>(cartRemoveProduct);
  }

  FutureOr<void> cartInitalEvent(CartInitalEvent event, Emitter<CartState> emit) {
    emit(CartSuccess(CartItems:CartItems ));
  }

  FutureOr<void> cartRemoveProduct(CartRemoveProduct event, Emitter<CartState> emit) {
    CartItems.remove(event.productDetails);
    emit(CartSuccess(CartItems: CartItems));
    emit(CartRemoveProductClicked());
  }
}
