import 'package:flutter/material.dart';
import 'src/halaman_home.dart';
import 'src/halaman_login.dart';
import 'src/halaman_signup.dart';
// import 'src/halaman_jenisbatu.dart';
// import 'src/halaman_detailbatu.dart';
import 'src/nav_bawah.dart';

void main() {
  runApp(const EnsiklopediaBatuApp());
}

class EnsiklopediaBatuApp extends StatelessWidget {
  const EnsiklopediaBatuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ensiklopedia Batu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          primary: Colors.blueGrey.shade700,
          secondary: Colors.blueGrey.shade300,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignUpPage(),
        '/jenisBatu': (context) => const BottomNavBar(),
      },
    );
  }
}
