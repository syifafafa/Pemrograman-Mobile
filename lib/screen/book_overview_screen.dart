import 'package:flutter/material.dart';
import 'package:tugas_minggu2/widget/book_grid.dart';

class book_overview_screen extends StatelessWidget {
  var myAppBar = AppBar(
    title: Text(
      "Course",
      style: TextStyle(color: Colors.white, fontSize: 25),
    ),
    backgroundColor: Color.fromRGBO(57, 91, 100, 1),
    elevation: 0,
    toolbarHeight: 60,
    actions: <Widget>[
      Padding(
        padding: const EdgeInsets.only(bottom: 10, top: 10),
        child: IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.search,
              color: Colors.white,
            )),
      ),
      Padding(
        padding: const EdgeInsets.only(bottom: 10, top: 5),
        child: IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.notifications,
              color: Colors.white,
            )),
      ),
    ],
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar,
      backgroundColor: Color.fromRGBO(165, 201, 202, 1),
      body: book_Grid(),
    );
  }
}
