part of 'wishlist_bloc.dart';

@immutable
abstract class WishlistState {}
abstract class WishlistActionState extends WishlistState{}

 class WishlistInitial extends WishlistState {}
 class WishlistSuccess extends WishlistState{
   final List<ProductDetails> WishlistItems;

  WishlistSuccess({required this.WishlistItems});
 }
 class WishlistItemRemovedClicked extends WishlistActionState{}
 class CartItemAdded extends WishlistActionState{}





