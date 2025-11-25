part of 'cart_bloc.dart';

@immutable
abstract class CartEvent {}

 class CartInitalEvent extends CartEvent{}

class CartRemoveProduct extends CartEvent{
 final ProductDetails productDetails;

  CartRemoveProduct({required this.productDetails});
}
