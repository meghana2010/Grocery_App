part of 'wishlist_bloc.dart';

@immutable
abstract class WishlistEvent {}
class WishlistInitalEvent extends WishlistEvent{}

class WishlistRemoveProduct extends WishlistEvent{
 final ProductDetails productDetails;

  WishlistRemoveProduct({required this.productDetails});

  
}
class AddToCartFromWishlistEvent extends WishlistEvent {
  final ProductDetails product;
  AddToCartFromWishlistEvent({required this.product});
}
