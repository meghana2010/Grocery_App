part of 'home_bloc.dart';

@immutable
abstract class HomeState {}

abstract class HomeActionState extends HomeState{}

 class HomeInitial extends HomeState {

}

 class HomeLoading extends HomeState {

}

 class HomeSuccess extends HomeState {
final List<ProductDetails>products;


  HomeSuccess({required this.products});
}


 class HomeFailure extends HomeState {

}

class HomewishlistEventNavigateActionState extends HomeActionState{

}
class HomeCartEventNavigateActionState extends HomeActionState{

}

class HomeWishlistProductItemClicked extends HomeActionState{

}
class HomeCartProductItemClicked extends HomeActionState{
  
}

