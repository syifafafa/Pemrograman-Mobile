import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:tugas_minggu2/Provider/all_books.dart';
import 'package:tugas_minggu2/Provider/auth.dart';
import 'package:tugas_minggu2/models/book.dart';
import 'package:tugas_minggu2/pages/SignUp.dart';
import 'package:tugas_minggu2/pages/SignIn.dart';
import 'package:tugas_minggu2/screen/home.dart';
import 'package:tugas_minggu2/pages/input.dart';
import 'package:tugas_minggu2/pages/menu.dart';
import 'pages/component/drawer.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => books()),
        ChangeNotifierProvider(create: (context) => AuthService())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        // routes: {
        initialRoute: "/login",
        // },
        routes: {
          '/login': (context) => Login(),
          '/regis': (context) => Regis(),
          '/home': (context) => home(),
          // '/course': (context) => course(),
          '/menu': (context) => Menu(),
          '/drawer': (context) => headerDrawer(),
          '/input': (context) => input()
        },
      ),
    );
  }
}

/*FutureBuilder(
      future: Future.delayed(Duration(seconds: 3)),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return splashscreen();
        } else return MaterialApp;{
          
        }
      },*/