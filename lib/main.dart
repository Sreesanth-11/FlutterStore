import 'package:flutter/material.dart';
import 'package:flutter_shop/Pages/home_page.dart';

void main() {
  runApp(const AppMain());
}

class AppMain extends StatelessWidget {
  const AppMain({super.key});

  @override
  Widget build(BuildContext context) {
    return HomePage();
  }
}
