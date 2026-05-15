import 'package:barika_admin_panel/providers/allProduct-provider.dart';
import 'package:barika_admin_panel/providers/category-provider.dart';
import 'package:barika_admin_panel/providers/dark-theme-provider.dart';
import 'package:barika_admin_panel/providers/order-provider.dart';
import 'package:barika_admin_panel/providers/user-provider.dart';
import 'package:barika_admin_panel/screens/admin-page/admin_page.dart';
import 'package:barika_admin_panel/screens/login-page/login_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: FirebaseOptions(
          apiKey: "AIzaSyAy8VOqUdbRDIzcGB8j3l1h_Pv7Hrnw84o",
          authDomain: "barika-8bfa5.firebaseapp.com",
          projectId: "barika-8bfa5",
          storageBucket: "barika-8bfa5.appspot.com",
          messagingSenderId: "119373247023",
          appId: "1:119373247023:web:ff4246d13baaf3c2aa4cda",
          measurementId: "G-52JP4P0NNG"
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthNotifier>(
            create: (context) => AuthNotifier()),
        ChangeNotifierProvider<DarkThemeProvider>(
            create: (context) => DarkThemeProvider()),
        ChangeNotifierProvider<OrderProvider>(
            create: (context) => OrderProvider()),
        ChangeNotifierProvider<AllProductProvider>(
            create: (context) => AllProductProvider()),
        ChangeNotifierProvider<CategoryProvider>(
            create: (context) => CategoryProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          "/login": (context) => LoginScreen(),
          "/admin-home": (context) => AdminHomePage(),
        },
        initialRoute: "/login",
      ),
    );
  }
}
