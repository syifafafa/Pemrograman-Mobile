import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:tugas_minggu2/models/book.dart';
import 'package:http/http.dart' as http;

class books with ChangeNotifier {
  List<book> _bookItem = [];

  List<book> get bookItem {
    return [..._bookItem];
  }

  Future<void> postArticle(String uidBook, String titleBook,
      String descriptionBook, String imageUrlBook) {
    //String tokent = tokenAccess();
    Uri url =
        Uri.parse('https://comadatabase-default-rtdb.firebaseio.com/book.json');

    //print(_userArticle);
    return http
        .post(url,
            body: json.encode({
              'uidBook': uidBook,
              'titleBook': titleBook,
              'descriptionBook': descriptionBook,
              'imageUrlBook': imageUrlBook
            }))
        .then((response) {
      _bookItem.add(book(
          idBook: json.decode(response.body)["name"].toString(),
          uidBook: uidBook,
          titleBook: titleBook,
          descriptionBook: descriptionBook,
          imageUrlBook: imageUrlBook));
      notifyListeners();
      print(json.decode(response.body.toString()));
    });
  }

  Future<void> dataMaster() async {
    //String tokent = tokenAccess();
    // print(token);
    Uri url =
        Uri.parse('https://comadatabase-default-rtdb.firebaseio.com/book.json');

    print(url);

    var hasilGetData = await http.get(url);

    var dataResponse = json.decode(hasilGetData.body) as Map<String, dynamic>?;
    //print(dataResponse);

    _bookItem.clear();
    dataResponse?.forEach(
      (key, value) {
        _bookItem.add(
          book(
            idBook: key,
            uidBook: value["uidBook"],
            titleBook: value["titleBook"],
            descriptionBook: value["descriptionBook"],
            imageUrlBook: value["imageUrlBook"],
          ),
        );
      },
    );
    notifyListeners();

    print("Data Master Berhasil Diambil");
  }
}
