import 'package:flutter/material.dart';
import 'package:tugas_minggu2/pages/component/drawer.dart';
import 'package:tugas_minggu2/pages/SignIn.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    /*final mediaqueryheight =
        MediaQuery.of(context).size.height; //setting tinggi keseluruhan device
    var myAppBar = AppBar(
      title: Text("COMA"),
      backgroundColor: Color.fromRGBO(57, 91, 100, 1),
      actions: <Widget>[
        IconButton(onPressed: () {}, icon: Icon(Icons.search)),
        IconButton(onPressed: () {}, icon: Icon(Icons.notifications)),
      ],
    );
    final bodyheight = mediaqueryheight -
        myAppBar.preferredSize.height -
        MediaQuery.of(context)
            .padding
            .top; //membuat variabel untuk menghitung tinggi keseluruhan dari body saja
    final mediaquerywidth = MediaQuery.of(context).size.width;
    final bool isLandScape =
        MediaQuery.of(context).orientation == Orientation.landscape;
*/
    var mydrawer = Drawer(
      backgroundColor: Color.fromRGBO(165, 201, 202, 1),
      child: SingleChildScrollView(
        child: Column(
          children: [
            headerDrawer(),
            ListTile(
              leading: Icon(Icons.people),
              title: Text(
                "Profile",
                style: TextStyle(fontSize: 20),
              ),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.library_books),
              title: Text(
                "Library",
                style: TextStyle(fontSize: 20),
              ),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text(
                "Home",
                style: TextStyle(fontSize: 20),
              ),
              onTap: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => home()));
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text(
                "Log out",
                style: TextStyle(fontSize: 20),
              ),
              onTap: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => Login()));
              },
            ),
          ],
        ),
      ),
    );

    return Scaffold(
      backgroundColor: Color.fromRGBO(57, 91, 100, 1),
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(57, 91, 100, 1),
        elevation: 0,
      ),
      drawer: mydrawer,
      body: ListView(children: [
        Column(
          children: <Widget>[
            Stack(
              children: <Widget>[
                Container(
                  alignment: Alignment.center,
                  height: size.height * 0.2,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(57, 91, 100, 1),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.only(bottom: 90, right: 30, left: 30),
                    child: Row(
                      children: const [
                        Text("Hello User!",
                            style:
                                TextStyle(color: Colors.black, fontSize: 40)),
                        Spacer(),
                        SizedBox(
                          child: Positioned.fill(
                              child: CircleAvatar(
                            radius: 40,
                            backgroundImage: AssetImage("images/gambar.png"),
                          )),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 0,
                  right: 0,
                  child: Container(
                    margin: EdgeInsets.all(4.0),
                    height: 54,
                    decoration: BoxDecoration(
                        color:
                            Color.fromRGBO(255, 255, 255, 1).withOpacity(0.55),
                        borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      children: const [
                        Expanded(
                          child: TextField(
                            textAlign: TextAlign.left,
                            decoration: InputDecoration(
                                hintText: '  Search',
                                hintStyle: TextStyle(fontSize: 20),
                                enabledBorder: InputBorder.none,
                                disabledBorder: InputBorder.none,
                                suffixIcon: Icon(Icons.search)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 30),
          child: Expanded(
            child: Stack(
              children: [
                Container(
                  decoration: const BoxDecoration(
                      color: Color.fromRGBO(165, 201, 202, 1),
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(60),
                          topRight: Radius.circular(60))),
                  child: Column(children: <Widget>[
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 20, left: 30, right: 30),
                      child: Stack(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                color: Color.fromRGBO(57, 91, 100, 0.79),
                                borderRadius: BorderRadius.circular(40)),
                            child: Column(
                              children: const [
                                Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text("Quote Of the Day",
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 20)),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: SizedBox(
                                    height: 90,
                                    child: Padding(
                                      padding:
                                          EdgeInsets.only(left: 15, top: 20),
                                      child: Text(
                                          "Lorem ipsum dolor sit amet, runt mollit anim id est laborum",
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 20)),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        Padding(
                          padding:
                              EdgeInsets.only(top: 20, bottom: 10, right: 210),
                          child: Text(
                            "Continue Reading",
                            textAlign: TextAlign.left,
                            style: TextStyle(color: Colors.black, fontSize: 20),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 170,
                      child: ListView(
                        padding: EdgeInsets.only(left: 10, right: 10),
                        scrollDirection: Axis.horizontal,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  width: 100,
                                  height: 147,
                                  child: Image.asset(
                                    "images/Cover1.png",
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    "Judul",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  width: 100,
                                  height: 147,
                                  child: Image.asset(
                                    "images/Cover1.png",
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    "Judul",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  width: 100,
                                  height: 147,
                                  child: Image.asset(
                                    "images/Cover1.png",
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    "Judul",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  width: 100,
                                  height: 147,
                                  child: Image.asset(
                                    "images/Cover1.png",
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    "Judul",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  width: 100,
                                  height: 147,
                                  child: Image.asset(
                                    "images/Cover1.png",
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    "Judul",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Container(
                                  width: 100,
                                  height: 147,
                                  child: Image.asset(
                                    "images/Cover1.png",
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Text(
                                    "Judul",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        const Padding(
                          padding:
                              EdgeInsets.only(top: 20, bottom: 10, right: 210),
                          child: Text(
                            "Trending",
                            textAlign: TextAlign.left,
                            style: TextStyle(color: Colors.black, fontSize: 20),
                          ),
                        ),
                        SizedBox(
                          height: 150,
                          child: ListView(
                            padding: EdgeInsets.only(left: 10, right: 10),
                            scrollDirection: Axis.horizontal,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: Container(
                                  width: 100,
                                  color: Color.fromRGBO(57, 91, 100, 0.79),
                                  child: const Padding(
                                    padding: EdgeInsets.only(top: 30),
                                    child: Text(
                                      "Fisika",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontSize: 30, color: Colors.white),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 10, right: 10),
                                child: Container(
                                  width: 100,
                                  height: 100,
                                  color: Color.fromRGBO(57, 91, 100, 0.79),
                                  child: const Padding(
                                    padding: EdgeInsets.only(top: 30),
                                    child: Text(
                                      "Fisika",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontSize: 30, color: Colors.white),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 10, right: 10),
                                child: Container(
                                  width: 100,
                                  height: 100,
                                  color:
                                      const Color.fromRGBO(57, 91, 100, 0.79),
                                  child: const Padding(
                                    padding: EdgeInsets.only(top: 30),
                                    child: Text(
                                      "Fisika",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontSize: 30, color: Colors.white),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: Container(
                                  width: 100,
                                  height: 100,
                                  color: Color.fromRGBO(57, 91, 100, 0.79),
                                  child: const Padding(
                                    padding: EdgeInsets.only(top: 30),
                                    child: Text(
                                      "Fisika",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontSize: 30, color: Colors.white),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: 10, top: 30, right: 280),
                    ),
                  ]),
                ),
              ],
            ),
          ),
        ),
      ]),
    );
  }
}
