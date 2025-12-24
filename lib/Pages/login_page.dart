import 'package:flutter/material.dart';
import 'package:flutter_shop/utils/routes.dart';


class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                child: Column(
                  children: [
                  Image.asset(
                    "assets/images/login.png",
                    height: 200,
                    fit: BoxFit.fill,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Welcome user!",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    obscureText: false,
                    decoration: InputDecoration(
                      hintText: "UserName",
                      labelText: "Enter the Username"
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Password",
                      labelText: "Enter the Password"
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(onPressed: (){
                      Navigator.pushNamed(context, MyRoutes.HomeRoute);
                    }, 
                    child: Text("Login"),
                    ),
                  ),
                
                ],
                ),
              ),
            ],
          ),
      )
    );
  }
}
