import 'package:flutter/material.dart';
import 'package:tugas_minggu2/screen/home.dart';
import 'component/drawer.dart';
import 'SignIn.dart';

class isi_course extends StatefulWidget {
  const isi_course({super.key});

  @override
  State<isi_course> createState() => _isi_courseState();
}

class _isi_courseState extends State<isi_course> {
  @override
  Widget build(BuildContext context) {
    var myAppBar = AppBar(
      title: Text(
        "Fisika",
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
      backgroundColor: Color.fromRGBO(165, 201, 202, 1),
      appBar: myAppBar,
      body: Stack(
        children: <Widget>[
          Column(
            children: [
              Center(
                child: SizedBox(
                  height: 140,
                  width: 400,
                  child: Image.asset("images/Asset_2.png"),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 20, bottom: 20),
                  child: Text(
                    "FISIKA",
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
