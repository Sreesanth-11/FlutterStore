import 'package:flutter/material.dart';
import 'package:flutter_shop/Pages/home_page.dart';
import 'package:flutter_shop/Pages/login_page.dart';
import 'package:flutter_shop/utils/routes.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const AppMain());
}

class AppMain extends StatelessWidget {
  const AppMain({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: GoogleFonts.lato().fontFamily,
        primarySwatch: Colors.deepPurple,
      ),
      darkTheme: ThemeData(
        fontFamily: GoogleFonts.lato().fontFamily,
        primarySwatch: Colors.blue,
      ),
      themeMode: ThemeMode.light,
      initialRoute: MyRoutes.HomeRoute,
      routes: {
        "/": (context) => LoginPage(),
        MyRoutes.LoginRoute : (context) => LoginPage(),
        MyRoutes.HomeRoute : (context) => HomePage()
      },
    );
  }
}
