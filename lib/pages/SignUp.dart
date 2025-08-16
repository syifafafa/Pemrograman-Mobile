import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas_minggu2/pages/SignIn.dart';
import '../Provider/auth.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Regis extends StatefulWidget {
  const Regis({super.key});

  @override
  State<Regis> createState() => _RegisState();
}

class _RegisState extends State<Regis> {
  final TextEditingController unameController = TextEditingController();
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
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 120, top: 20),
                  child: Text(
                    "COMA",
                    style: TextStyle(
                        color: Color.fromRGBO(165, 201, 202, 1),
                        fontSize: 55,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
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
                      labelText: "Email",
                      icon: Icon(
                        Icons.mail,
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
                  controller: unameController,
                  decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      labelText: "Username",
                      icon: const Icon(
                        Icons.person,
                        color: Colors.white,
                      ),
                      border: UnderlineInputBorder(
                          borderRadius: BorderRadius.circular(10))),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 40),
              child: SizedBox(
                width: 350,
                height: 50,
                child: TextFormField(
                  controller: passwordController,
                  decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      labelText: "password",
                      icon: const Icon(
                        Icons.key,
                        color: Colors.white,
                      ),
                      border: UnderlineInputBorder(
                          borderRadius: BorderRadius.circular(10))),
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent, elevation: 0),
              child: Container(
                  height: 50,
                  width: 350,
                  decoration: BoxDecoration(
                      color: Color.fromRGBO(165, 201, 202, 1),
                      borderRadius: BorderRadius.circular(10)),
                  child: const Padding(
                    padding: EdgeInsets.only(left: 145, top: 10),
                    child: Text(
                      "Sign Up",
                      style: TextStyle(
                          color: Color.fromRGBO(57, 91, 100, 1),
                          fontWeight: FontWeight.bold,
                          fontSize: 20),
                    ),
                  )),
              onPressed: () async {
                try {
                  await authService.createUserWithEmailAndPassword(
                      emailController.text, passwordController.text);
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (context) => Login()));
                } on FirebaseAuthException catch (error) {
                  errorMessage = error.message!;
                  {
                    showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            shape: const RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(15.0))),
                            backgroundColor: Colors.white,
                            title: const Text(
                              "Error",
                              style: TextStyle(color: Colors.blue),
                            ),
                            content: Text(
                              errorMessage,
                              style: const TextStyle(color: Colors.blue),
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
                        });
                  }
                }
              },
            ),
            const Padding(
              padding: EdgeInsets.only(top: 30, bottom: 5),
              child: Text(
                "Already have account?",
                style: TextStyle(color: Colors.white),
              ),
            ),
            TextButton(
              child: Text("Login"),
              onPressed: () {
                Navigator.pop(
                    context, MaterialPageRoute(builder: (context) => Login()));
              },
            ),
          ],
        ),
      ),
    );
  }
}
