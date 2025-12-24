import 'package:flutter/material.dart';
import 'package:flutter_shop/utils/routes.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String name = "";
  bool btnClicked = false;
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
                  Text(
                    "Welcome $name!",
                    style: const TextStyle(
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
                    onChanged: (value) => {
                      name = value,
                      setState(() {})
                    },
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
                  InkWell(
                    
                    onTap: () async=> {
                      
                      setState(()  {
                        btnClicked = true;
                      }),
                      await Future.delayed(Duration(seconds: 1)),
                      Navigator.pushNamed(context, MyRoutes.HomeRoute),
                    },
                    child: AnimatedContainer(
                      alignment: AlignmentGeometry.center,
                      duration: Duration(seconds: 1),
                      curve: Curves.easeInOut,
                      height: 50,
                      width: btnClicked? 50 : 150,
                      child:  btnClicked? Icon(Icons.done, color: Colors.white,) : Text("Login", style: TextStyle(
                        color: Colors.white,
                        fontSize: 18
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        borderRadius: btnClicked? BorderRadius.all(Radius.circular(50)) : BorderRadius.all(Radius.circular(10))
                      ),
                      ),
                  )
                
                ],
                ),
              ),
            ],
          ),
      )
    );
  }
}
