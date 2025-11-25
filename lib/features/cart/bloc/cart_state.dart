part of 'cart_bloc.dart';

@immutable
abstract class CartState {}
abstract class CartActionState extends CartState {}

 class CartInitial extends CartState {}
 class CartSuccess extends CartState {
  final List<ProductDetails> CartItems;
  CartSuccess({required this.CartItems});
}

class CartRemoveProductClicked extends CartActionState{}
