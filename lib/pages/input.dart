import 'package:flutter/material.dart';
import 'component/drawer.dart';
import 'SignIn.dart';

class input extends StatefulWidget {
  input({Key? key}) : super(key: key);
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController imageController = TextEditingController();
  final TextEditingController tagController = TextEditingController();
  final TextEditingController contentController = TextEditingController();
  @override
  State<input> createState() => _inputState();
}

class _inputState extends State<input> {
  @override
  Widget build(BuildContext context) {
    var mydrawer = Drawer(
      backgroundColor: Color.fromRGBO(165, 201, 202, 1),
      child: Padding(
        padding: const EdgeInsets.only(top: 45),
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
                leading: Icon(Icons.logout),
                title: Text(
                  "Log out",
                  style: TextStyle(fontSize: 20),
                ),
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => Login()));
                },
              ),
            ],
          ),
        ),
      ),
    );
    Size size = MediaQuery.of(context).size;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
          backgroundColor: Color.fromRGBO(57, 91, 100, 1),
          appBar: AppBar(
            backgroundColor: Color.fromRGBO(57, 91, 100, 1),
            elevation: 0,
            title: Center(child: Text('Input Materi')),
          ),
          drawer: mydrawer,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Container(
                    width: 250,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(165, 201, 202, 1),
                    ),
                    child: Text(
                      "Nama Materi",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black, fontSize: 30),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: SizedBox(
                    width: 450,
                    height: 50,
                    child: TextFormField(
                      textAlign: TextAlign.left,
                      decoration: InputDecoration(
                        hintText: 'Input Nama Materi',
                        filled: true,
                        fillColor: Colors.white,
                        border: UnderlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Container(
                    width: 250,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(165, 201, 202, 1),
                    ),
                    child: Text(
                      "Isi Materi",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black, fontSize: 30),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: SizedBox(
                    width: 450,
                    height: 400,
                    child: TextFormField(
                      minLines: 1,
                      maxLines: 10,
                      keyboardType: TextInputType.multiline,
                      textAlign: TextAlign.left,
                      decoration: InputDecoration(
                        hintText: 'Input Url Foto',
                        filled: true,
                        fillColor: Colors.white,
                        border: UnderlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Container(
                    width: 250,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(165, 201, 202, 1),
                    ),
                    child: Text(
                      "Url Foto",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black, fontSize: 30),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: SizedBox(
                    width: 450,
                    height: 400,
                    child: TextFormField(
                      minLines: 1,
                      maxLines: 10,
                      keyboardType: TextInputType.multiline,
                      textAlign: TextAlign.left,
                      decoration: InputDecoration(
                        hintText: 'Input Isi Materi',
                        filled: true,
                        fillColor: Colors.white,
                        border: UnderlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                ),
                ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                        shadowColor: Colors.black,
                        backgroundColor: Color.fromRGBO(165, 201, 202, 1)),
                    child: Text(
                      "Submit",
                      style: TextStyle(
                        fontSize: 12,
                        fontFamily: 'Montserrat',
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ))
              ],
            ),
          )),
    );
  }
}
