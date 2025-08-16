import 'package:flutter/material.dart';
import '../SignIn.dart';

// ignore: camel_case_types
class headerDrawer extends StatefulWidget {
  const headerDrawer({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _headerDrawerState createState() => _headerDrawerState();
}

class _headerDrawerState extends State<headerDrawer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color.fromRGBO(57, 91, 100, 1),
      width: double.infinity,
      height: 200,
      padding: EdgeInsets.only(top: 10.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
                width: 60,
                height: 60,
                child: CircleAvatar(
                    child: Image.asset(
                  "images/cat mem.png",
                  width: 40,
                  height: 40,
                ))),
          ),
          const Text(
            "tsalisa (019) dan noel (034)",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color.fromRGBO(165, 201, 202, 1),
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}
