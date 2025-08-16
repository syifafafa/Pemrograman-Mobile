import 'package:flutter/material.dart';

class body_prof extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Column(
      children: <Widget>[
        Container(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
          ),
          height: size.height * 0.2,
          decoration: BoxDecoration(
            color: Color.fromRGBO(57, 91, 100, 0.79),
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(36),
                bottomRight: Radius.circular(36)),
          ),
          child: Row(
            children: [
              Text("Hello User!",
                  style: TextStyle(color: Colors.white, fontSize: 30)),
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
      ],
    );
  }
}
