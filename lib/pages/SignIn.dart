import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas_minggu2/pages/menu.dart';
import 'package:tugas_minggu2/pages/SignUp.dart';
import 'package:tugas_minggu2/screen/course.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../Provider/auth.dart';

class Login extends StatefulWidget {
  Login({super.key});
  bool checkedValue = false;

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  String errorMessage = '';

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: Color.fromRGBO(57, 91, 100, 1),
          body: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8, top: 100),
                child: Container(
                  height: 150,
                  width: 200,
                  child: Image.asset("images/gambar.png"),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Text(
                    "COMA",
                    style: TextStyle(
                        color: Color.fromRGBO(165, 201, 202, 1),
                        fontSize: 55,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: SizedBox(
                  width: 350,
                  height: 50,
                  child: TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        labelText: "E-Mail",
                        icon: Icon(
                          Icons.person,
                          color: Colors.white,
                        ),
                        border: UnderlineInputBorder(
                            borderRadius: BorderRadius.circular(10))),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: SizedBox(
                  width: 350,
                  height: 50,
                  child: TextFormField(
                    controller: passwordController,
                    decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: "Password",
                        icon: Icon(
                          Icons.key,
                          color: Colors.white,
                        ),
                        border: UnderlineInputBorder(
                            borderRadius: BorderRadius.circular(10))),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 5, left: 10),
                    child: Checkbox(
                        value: widget.checkedValue,
                        onChanged: (value) {
                          setState(() {
                            widget.checkedValue = !widget.checkedValue;
                          });
                        }),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5, left: 2),
                    child: Text("Remember Me",
                        style: TextStyle(color: Colors.white)),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 110, top: 5),
                    child: Text(
                      "Forget Password?",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent, elevation: 0),
                child: Container(
                    height: 50,
                    width: 300,
                    decoration: BoxDecoration(
                        color: Color.fromRGBO(165, 201, 202, 1),
                        borderRadius: BorderRadius.circular(10)),
                    child: Center(
                      child: Text(
                        "Login",
                        style: TextStyle(
                            color: Color.fromRGBO(57, 91, 100, 1),
                            fontWeight: FontWeight.bold,
                            fontSize: 20),
                      ),
                    )),
                onPressed: () async {
                  try {
                    await authService.signInWithEmailAndPassword(
                        emailController.text, passwordController.text);
                    Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => Menu()));
                  } on FirebaseAuthException catch (error) {
                    errorMessage = error.message!;
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15.0))),
                          backgroundColor: Colors.white,
                          title: const Text(
                            "Error",
                            style: TextStyle(color: Colors.blue),
                          ),
                          content: Text(
                            errorMessage,
                            style: TextStyle(color: Colors.blue),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text(
                                "Continue",
                                style: TextStyle(
                                    color: Colors.orange,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  }
                },
                // onPressed: () {
                //   Navigator.push(context, MaterialPageRoute(builder: (context) {
                //     return Menu();
                //   }));
                // },
              ),
              Padding(
                padding: const EdgeInsets.only(top: 50, bottom: 5),
                child: Text(
                  "Doesn't have account?",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              TextButton(
                child: Text("register"),
                onPressed: () {
                  Navigator.of(context).pushNamed('/regis');
                },
              ),
            ],
          )),
    );
  }
}
