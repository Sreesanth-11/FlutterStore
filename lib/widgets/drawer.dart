import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final imgUrl = "https://imgs.search.brave.com/QvfYzRJJSmVaxtXDSV0yFbbf8OKJ4XZfHcf5dG9nq3s/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly90My5m/dGNkbi5uZXQvanBn/LzAxLzczLzc3LzAw/LzM2MF9GXzE3Mzc3/MDA2OF9MUlF5TlVa/UW45V3RReUpvSnNP/RXdLOHF3Qnp5cEJt/MC5qcGc";
    return Drawer(
      
      child: Container(
        color: Colors.deepPurple,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              padding: EdgeInsets.zero,
              child: UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.deepPurple
                ),
              margin: EdgeInsets.zero,
              accountName: Text("Sreesanth"), 
              accountEmail: Text('dammuvenkatasreesanth@gmail.com'),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(imgUrl),
              ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home, color: Colors.white,),
              title: Text("Home", style: TextStyle(
                color: Colors.white,
                fontSize: 18
              ),),
            ),
            ListTile(
              leading: Icon(Icons.account_circle, color: Colors.white,),
              title: Text("Profile", style: TextStyle(
                color: Colors.white,
                fontSize: 18
              ),),
            ),
            ListTile(
              leading: Icon(Icons.email, color: Colors.white,),
              title: Text("Email Me", style: TextStyle(
                color: Colors.white,
                fontSize: 18
              ),),
            ),
          ],
        ),
      ),
    );
  }
}