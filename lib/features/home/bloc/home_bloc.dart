import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:practice_app/data/cart_items.dart';
import 'package:practice_app/data/grocery_data.dart';
import 'package:practice_app/data/wishlist_items.dart';
import 'package:practice_app/features/home/model/home_product_details.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeInitialState>(homeInitialState);
    on<HomewishlistEvent>(homewishlistEvent);
    on<HomecartEvent>(homecartEvent);
    on<HomewishlistEventNavigate>(homewishlistEventNavigate);
    on<HomecartEventNavigate>(homecartEventNavigate);
  }
  FutureOr<void> homeInitialState(
    HomeInitialState event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    await Future.delayed(Duration(seconds: 3));
    emit(
      HomeSuccess(
        products: GroceryData.grocerydata
            .map(
              (e) => ProductDetails(
                id: e['id'],
                name: e['name'],
                price: e['price'],
                unit: e['unit'],
                image:e['image']
              ),
            )
            .toList(),
            
      ),
    );
  }

  FutureOr<void> homewishlistEvent(
    HomewishlistEvent event,
    Emitter<HomeState> emit,
  ) {
    
    print('Wishlist clicked');
    WishlistItems.add(event.clickedItems);
    emit(HomeWishlistProductItemClicked());
  }

  FutureOr<void> homecartEvent(HomecartEvent event, Emitter<HomeState> emit) {
    print('cart clicked');
    CartItems.add(event.clickedItems);
    emit(HomeCartProductItemClicked());
  }

  FutureOr<void> homewishlistEventNavigate(
    HomewishlistEventNavigate event,
    Emitter<HomeState> emit,
  ) {
    print('Wishlist Navigate clicked');
    emit(HomewishlistEventNavigateActionState());
  }

  FutureOr<void> homecartEventNavigate(
    HomecartEventNavigate event,
    Emitter<HomeState> emit,
  ) {
    print('cart Navigate clicked');
    emit(HomeCartEventNavigateActionState());
  }
}
