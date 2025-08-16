import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book.dart';

class history extends StatelessWidget {
  const history({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final data = Provider.of<book>(context);
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 100,
            height: 147,
            child: Image.network(
              data.imageUrlBook,
              fit: BoxFit.fill,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              data.titleBook,
              style: TextStyle(fontSize: 15),
            ),
          )
        ],
      ),
    );
  }
}
