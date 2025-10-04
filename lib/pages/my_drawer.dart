import 'package:flutter/material.dart';

class MyDrawer extends StatefulWidget {
  const MyDrawer({super.key});

  @override
  State<MyDrawer> createState() => _MyDrawerState();
}

class _MyDrawerState extends State<MyDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        child: ListView(
          children: [
            DrawerHeader(
              padding: EdgeInsets.zero,
              child: UserAccountsDrawerHeader(
                margin: EdgeInsets.zero,
                accountName: Text("Daleep Kumar Joya"),
                accountEmail: Text("daleepjoya98@gmail.com"),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage("assets/images/ImgIcon.png"),
                ),
              ),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.person, size: 30, color: Colors.blue),
              title: Text(
                "Daleep Kumar Joya",
                style: TextStyle(color: Colors.blue),
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.contact_phone_rounded,
                size: 30,
                color: Colors.blue,
              ),
              title: Text(
                "+923243053647",
                style: TextStyle(color: Colors.blue),
              ),
            ),
            ListTile(
              leading: Icon(Icons.location_city, size: 30, color: Colors.blue),
              title: Text(
                "Daharki ,Sindh, Pakistan",
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
