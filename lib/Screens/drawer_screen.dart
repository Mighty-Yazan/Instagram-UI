import 'package:flutter/material.dart';

class DrawerScreen extends StatefulWidget {
  const DrawerScreen({super.key});

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Drawer Screen",
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.fromLTRB(5, 35, 5, 5),
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.all(Radius.circular(25)),
                image: DecorationImage(
                  image: NetworkImage(
                    'https://upload.wikimedia.org/wikipedia/commons/thumb/5/57/Abraham_Lincoln_1863_Portrait_%283x4_cropped%29.jpg/960px-Abraham_Lincoln_1863_Portrait_%283x4_cropped%29.jpg',
                  ),
                  fit: BoxFit.fill,
                ),
              ),
              child: SizedBox(height: 0),
            ),
            ListTile(
              tileColor: Colors.purple,
              title: Text("Home Screen", style: TextStyle(color: Colors.white)),
              onTap: () {},
              splashColor: Colors.deepPurple,
              leading: Icon(Icons.home, color: Colors.white),
            ),
            SizedBox(height: 10),
            ExpansionTile(
              title: Text(
                "Shopping Screens",
                style: TextStyle(color: Colors.white),
              ),
              collapsedIconColor: Colors.white,
              collapsedBackgroundColor: Colors.purple,
              backgroundColor: Colors.purple[400],
              children: [
                ListTile(
                  tileColor: Colors.purple,
                  title: Text("Pants", style: TextStyle(color: Colors.white)),
                  onTap: () {},
                  splashColor: Colors.deepPurple,
                  leading: Icon(Icons.shopping_basket, color: Colors.white),
                ),
                ListTile(
                  tileColor: Colors.purple,
                  title: Text("Shoes", style: TextStyle(color: Colors.white)),
                  onTap: () {},
                  splashColor: Colors.deepPurple,
                  leading: Icon(Icons.shopping_basket, color: Colors.white),
                ),
                ListTile(
                  tileColor: Colors.purple,
                  title: Text(
                    "T-shirts",
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {},
                  splashColor: Colors.deepPurple,
                  leading: Icon(Icons.shopping_basket, color: Colors.white),
                ),
              ],
            ),
            SizedBox(height: 10),
            ListTile(
              tileColor: Colors.purple,
              title: Text("Login", style: TextStyle(color: Colors.white)),
              onTap: () {},
              splashColor: Colors.deepPurple,
              leading: Icon(Icons.login, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
