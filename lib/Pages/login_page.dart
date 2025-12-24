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
  final _formKey = GlobalKey<FormState>();
  void toNextPage(BuildContext context) async {
    if(_formKey.currentState!.validate()){
      setState(()  {
      btnClicked = true;
      });
      await Future.delayed(Duration(milliseconds: 500));
      await Navigator.pushNamed(context, MyRoutes.HomeRoute);
      setState(()  {
      btnClicked = false;
      });
    }
    
  }
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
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
                    TextFormField(
                      obscureText: false,
                      decoration: InputDecoration(
                        hintText: "UserName",
                        labelText: "Enter the Username"
                      ),
                      validator: (value) {
                        if(value  == null || value.isEmpty) return "Username Must Not be Empty";
                        else return null;
                      },
                      onChanged: (value) => {
                        name = value,
                        setState(() {})
                      },
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      obscureText: true,
                      validator: (value) {
                        if(value  == null || value.isEmpty){
                          return "Password Must Not be Empty";
                          
                        };
                        if(value.length <= 6){
                          return "Password Length Should be grater than 6";
                        }
                        else return null;
                      },
                      decoration: InputDecoration(
                        hintText: "Password",
                        labelText: "Enter the Password"
                      ),
                    ),
                    const SizedBox(height: 20),
                    Material(
                      color: Colors.deepPurple,
                      borderRadius: btnClicked? BorderRadius.all(Radius.circular(50)) : BorderRadius.all(Radius.circular(10)),
                      child: InkWell(
                        
                        onTap: () => toNextPage(context),
                        child: AnimatedContainer(
                          alignment: AlignmentGeometry.center,
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                          height: 50,
                          width: btnClicked? 50 : 150,
                          child:  btnClicked? Icon(Icons.done, color: Colors.white,) : Text("Login", style: TextStyle(
                            color: Colors.white,
                            fontSize: 18
                            ),
                          ),
                        ),
                      ),
                    )
                  
                  ],
                  ),
                ),
              ],
            ),
        ),
      )
    );
  }
}
