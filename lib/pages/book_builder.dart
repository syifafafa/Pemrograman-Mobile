import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:provider/provider.dart';
import 'package:tugas_minggu2/widget/history.dart';

import '../models/book.dart';
import '../Provider/all_books.dart';

class BookBuilder extends StatefulWidget {
  const BookBuilder({
    super.key,
    required this.dataMainBook,
  });

  final List<book> dataMainBook;

  @override
  State<BookBuilder> createState() => _BookBuilderState();
}

class _BookBuilderState extends State<BookBuilder> {
  bool isInit = true;
  var futuredata;

  @override
  void initState() {
    futuredata = Provider.of<books>(context, listen: false).dataMaster();
  }

  @override
  Widget build(BuildContext context) {
    final bookData = Provider.of<books>(context);

    final allbook = bookData.bookItem;

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (context, counter) => ChangeNotifierProvider.value(
          value: allbook[counter], child: const history()),
      itemCount: allbook.length,
    );
  }
}
