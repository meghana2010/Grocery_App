part of 'home_bloc.dart';

@immutable
abstract class HomeEvent {}
class HomeInitialState extends HomeEvent{}

class HomewishlistEvent extends HomeEvent{
  final ProductDetails clickedItems;

  HomewishlistEvent({required this.clickedItems});

}
class HomecartEvent extends HomeEvent{
  final ProductDetails clickedItems;

  HomecartEvent({required this.clickedItems});

}

class HomewishlistEventNavigate extends HomeEvent{

}
class HomecartEventNavigate extends HomeEvent{

}

