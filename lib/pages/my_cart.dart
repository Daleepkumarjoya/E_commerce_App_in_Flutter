import 'package:flutter/material.dart';

class MyCart extends StatefulWidget {
  const MyCart({super.key});

  @override
  State<MyCart> createState() => _MyCartState();
}

class _MyCartState extends State<MyCart> {
  var myContent = [
    {
      "name":"Daleep Joya",
      "img":"assets/images/HD1.jpg",
      "itm":"2",
    },
    {
      "name":"Daleep Joya",
      "img":"assets/images/HD3.jpg",
      "itm":"1",
    },
    {
      "name":"Daleep Joya",
      "img":"assets/images/HD6.jpg",
      "itm":"3",
    },
    {
      "name":"Daleep Joya",
      "img":"assets/images/charger1.jpg",
      "itm":"2",
    },
    {
      "name":"Daleep Joya",
      "img":"assets/images/charger3.jpg",
      "itm":"2",
    },
    {
      "name":"Daleep Joya",
      "img":"assets/images/HD6.jpg",
      "itm":"3",
    },
    {
      "name":"Daleep Joya",
      "img":"assets/images/charger1.jpg",
      "itm":"2",
    },
    {
      "name":"Daleep Joya",
      "img":"assets/images/charger3.jpg",
      "itm":"2",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: Text("My Cart", style: TextStyle(color: Colors.white)),
      ),
      body: ListView.builder(itemBuilder: (context,index){
        return Padding(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),child: Material(
          color: Colors.blue,
          child: ListTile(
            leading:CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(
                myContent[index]["img"].toString(),
              ),
            ),
            title: Text(
              myContent[index]["name"].toString(),
              style: TextStyle(color: Colors.white,fontSize: 18),
            ),
            subtitle: Text(
              "Items : ${myContent[index]["itm"]}",
              style: TextStyle(color: Colors.white,fontSize: 18),
            ),
            trailing:IconButton(
              onPressed: () {
                setState(() {
                  myContent.removeAt(index);
                });
              },
              icon: Icon(
                Icons.remove,
                color: Colors.white,
                size: 30,
              ),
            ),
          ),
        ),);
      },itemCount: myContent.length,),
    );
  }
}
