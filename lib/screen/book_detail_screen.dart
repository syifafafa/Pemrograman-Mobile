import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas_minggu2/Provider/all_books.dart';

class book_detail_screen extends StatelessWidget {
  static const routeName = '/book-detail';

  String title;
  String description;
  String image;

  book_detail_screen(
      {required this.description, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    // final booksId = ModalRoute.of(context)!.settings.arguments as String;
    // final book = Provider.of<books>(context).findById(booksId);

    var myAppBar = AppBar(
      title: Text(
        title,
        style: TextStyle(color: Colors.black, fontSize: 25),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      toolbarHeight: 60,
      actions: <Widget>[
        Padding(
          padding: const EdgeInsets.only(bottom: 10, top: 10),
          child: IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.search,
                color: Colors.black,
              )),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 10, top: 5),
          child: IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.notifications,
                color: Colors.black,
              )),
        ),
      ],
    );

    var size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: myAppBar,
      backgroundColor: Color.fromRGBO(165, 201, 202, 1),
      body: ListView(
        children: <Widget>[
          Column(
            children: [
              Center(
                child: SizedBox(
                  height: 140,
                  width: 400,
                  child: Image.network(
                    image,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 30),
              Text(
                title,
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 15),
              Text(
                description,
                style: TextStyle(
                  fontSize: 24,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
