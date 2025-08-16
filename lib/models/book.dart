import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class book with ChangeNotifier {
  @required
  String idBook;
  @required
  String uidBook;
  @required
  String titleBook;
  @required
  String descriptionBook;
  @required
  String imageUrlBook;

  book({
    required this.idBook,
    required this.uidBook,
    required this.titleBook,
    required this.descriptionBook,
    required this.imageUrlBook,
  });
}
