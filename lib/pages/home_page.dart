import 'package:e_commerce_app/pages/my_drawer.dart';
import 'package:e_commerce_app/pages/my_helper.dart';
import 'package:e_commerce_app/pages/product_detail.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var arrContent = [
    {
      "img": "assets/images/SP1.jpg",
      "name": "Speaker",
      "price": 300,
      "MobileColor": "Black And White",
    },
    {
      "img": "assets/images/SP2.jpg",
      "name": "Sound",
      "price": 400,
      "MobileColor": "Black And White",
    },
    {
      "img": "assets/images/HD2.png",
      "name": "Cable",
      "price": 300,
      "MobileColor": "Black And White",
    },
    {
      "img": "assets/images/charger5.jpg",
      "name": "Charger",
      "price": 300,
      "MobileColor": "Black And White",
    },
    {
      "img": "assets/images/Mb1.jpg",
      "name": "Mobile",
      "price": 3000,
      "MobileColor": "Black And White",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage("assets/images/ImgIcon.png"),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Get Your Parts",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 26,
                ),
              ),
              Text(
                "Delivered",
                style: TextStyle(color: Colors.black, fontSize: 24),
              ),
              SizedBox(height: 20),
              Container(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Container(
                      alignment: Alignment.center,
                      width: MediaQuery.of(context).size.width / 5,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Material(
                        color: Colors.blue,
                        child: Text(
                          "All",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    MyHelper.CustomMaterial(
                      img: "assets/images/SP1.jpg",
                      text: "Speakers",
                    ),
                    SizedBox(width: 10),
                    MyHelper.CustomMaterial(
                      img: "assets/images/charger2.jpg",
                      text: "Chargers",
                    ),
                    SizedBox(width: 10),
                    MyHelper.CustomMaterial(
                      img: "assets/images/HD1.jpg",
                      text: "HeadPhones",
                    ),
                    SizedBox(width: 10),
                    MyHelper.CustomMaterial(
                      img: "assets/images/Mb1.jpg",
                      text: "Mobiles",
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),
              Container(
                height: MediaQuery.of(context).size.height / 2.7,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        left: 5,
                        right: 20,
                        bottom: 5,
                        top: 5,
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetail(),
                            ),
                          );
                        },
                        child: MyHelper.CustomCard(
                          img: arrContent[index]["img"].toString(),
                          text: arrContent[index]["name"].toString(),
                          price: int.parse(
                            arrContent[index]["price"].toString(),
                          ),
                          MobileColors: arrContent[index]["MobileColor"]
                              .toString(),
                        ),
                      ),
                    );
                  },
                  itemCount: arrContent.length,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Top Products Deals",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Container(
                height: MediaQuery.of(context).size.height / 2.7,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        left: 5,
                        right: 20,
                        bottom: 5,
                        top: 5,
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetail(),
                            ),
                          );
                        },
                        child: MyHelper.CustomCard(
                          img: arrContent[index]["img"].toString(),
                          text: arrContent[index]["name"].toString(),
                          price: int.parse(
                            arrContent[index]["price"].toString(),
                          ),
                          MobileColors: arrContent[index]["MobileColor"]
                              .toString(),
                        ),
                      ),
                    );
                  },
                  itemCount: arrContent.length,
                ),
              ),
            ],
          ),
        ),
      ),
      drawer: MyDrawer(),
    );
  }
}
