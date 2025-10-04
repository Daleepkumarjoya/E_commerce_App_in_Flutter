import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:e_commerce_app/pages/home_page.dart';
import 'package:e_commerce_app/pages/my_cart.dart';
import 'package:flutter/material.dart';

class MyBottomNavPage extends StatefulWidget {
  const MyBottomNavPage({super.key});

  @override
  State<MyBottomNavPage> createState() => _MyBottomNavPageState();
}

class _MyBottomNavPageState extends State<MyBottomNavPage> {
  int currentTabIndex = 0;
  late List<Widget>pages;
  late Widget currentPage;
  late HomePage home;
  late MyCart myCart ;

  @override
  void initState() {
    super.initState();
    home = HomePage();
    myCart = MyCart();
    pages = [home,myCart,];
    currentPage = HomePage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
          height: 65,
          backgroundColor: Colors.white,
          color: Colors.blue,
          animationDuration: Duration(seconds: 1),
          onTap: (int index){
            setState(() {
              currentTabIndex = index;
            });
          },
          items: [
        Icon(Icons.home,color: Colors.white,size: 30,),
        Icon(Icons.shopping_cart_outlined,color: Colors.white,size: 30,),
      ]),
      body: pages[currentTabIndex],
    );
  }
}
