import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Provider/all_books.dart';
import 'book_item.dart';

class book_Grid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bookData = Provider.of<books>(context);

    final allbook = bookData.bookItem;

    return GridView.builder(
      itemCount: allbook.length,
      itemBuilder: (ctx, counter) => ChangeNotifierProvider.value(
        value: allbook[counter],
        child: book_item(),
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 2,
        mainAxisSpacing: 10,
      ),
    );
  }
}
