import 'package:flutter/material.dart';

class splashscreen extends StatelessWidget {
  const splashscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color.fromRGBO(231, 246, 242, 1),
        body: Center(
          child: AspectRatio(
            aspectRatio: 3 / 2,
            child: Container(
              width: 100,
              height: 100,
              child: Image(
                image: AssetImage("images/gambar.png"),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
