import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:practice_app/features/cart/ui/grocery_cart.dart';
import 'package:practice_app/features/home/bloc/home_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice_app/features/home/ui/home_product_tile.dart';
import 'package:practice_app/features/home/ui/profile.dart' show ProfilePage;

import 'package:practice_app/features/wishtlist/ui/grocery_wishlist.dart';

class HomePage extends StatefulWidget {
  
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  
  final HomeBloc homebloc=HomeBloc();
  int selectedIndex=0;
 @override
  void initState() {
    homebloc.add(HomeInitialState());
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: [
          _buildHomeScreen(context),    
          _buildProfileScreen(),  
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Color.fromARGB(255, 216, 107, 218),
         unselectedLabelStyle: GoogleFonts.lato(fontWeight: FontWeight.bold),
         selectedLabelStyle:GoogleFonts.lato(fontWeight: FontWeight.bold) ,
        onTap: (index) {
          setState(() {
            selectedIndex = index; 
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget _buildHomeScreen(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
     bloc: homebloc, 
     listenWhen: (previous, current) =>current is HomeActionState,
     buildWhen: (previous, current) =>current is! HomeActionState,
      listener: (context, state) {
        if(state is HomeCartEventNavigateActionState){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Cart()));
       }
       else if(state is HomewishlistEventNavigateActionState){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Wishlist()));
       }else if(state is HomeCartProductItemClicked){
         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Cart Item clicked',style:GoogleFonts.lato(fontWeight: FontWeight.bold,fontSize: 10),)));
       }else if(state is HomeWishlistProductItemClicked){
         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Wishlist Item clicked',style:GoogleFonts.lato(fontWeight: FontWeight.bold,fontSize: 10))));
       }
       
      },
      builder: (context, state) {
        switch(state.runtimeType){
          case HomeLoading:
          return Scaffold(
            body: Center(child: CircularProgressIndicator(),),
          );
          case HomeSuccess:
          final SuccessState= state as HomeSuccess;
          return Scaffold(
          appBar: AppBar(
            backgroundColor: const Color.fromARGB(255, 216, 107, 218),
            title: Center(child: Text('Grocery App',style:GoogleFonts.lato(fontWeight: FontWeight.bold,fontSize: 25))),
            actions: [
              IconButton(onPressed: (){
                homebloc.add(HomewishlistEventNavigate());
              }, icon: Icon(Icons.favorite_border)),
              IconButton(onPressed: (){
                homebloc.add(HomecartEventNavigate());
              }, icon: Icon(Icons.shopping_cart_checkout_outlined))
            ],
          ),
          body:  GridView.builder(
  itemCount: SuccessState.products.length,
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,        
    mainAxisSpacing: 10,      
    crossAxisSpacing: 10,    
    childAspectRatio: 0.8,   
  ),
  itemBuilder: (context, index) {
    return HomeProductTile(
      homeBloc: homebloc,
      productDetails: SuccessState.products[index],
    );
  },
),


    

        );
        case HomeFailure:
        return Scaffold(
          body: Center(
            child: Text('It is a failure state....'),
          ),
        );
        default:
        return SizedBox();
        }

      
      },
    );
  }

Widget _buildProfileScreen() {
  return  ProfilePage(
    );
  }
}