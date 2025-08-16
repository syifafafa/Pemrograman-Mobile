import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas_minggu2/screen/book_detail_screen.dart';

import '../models/book.dart';

class book_item extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final DataBook = Provider.of<book>(context);
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => book_detail_screen(
                      title: DataBook.titleBook,
                      description: DataBook.descriptionBook,
                      image: DataBook.imageUrlBook,
                    )));
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: GridTile(
          footer: GridTileBar(
            backgroundColor: Colors.black87,
            title: Text(
              DataBook.titleBook,
              textAlign: TextAlign.center,
            ),
          ),
          child: Image.network(
            DataBook.imageUrlBook,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
    
    
    // ListView(
    //   children: [
    //     Padding(
    //       padding: const EdgeInsets.all(5),
    //       child: TextButton(
    //         child: Container(
    //           child: Stack(children: [
    //             Padding(
    //               padding: const EdgeInsets.only(top: 20),
    //             ),
    //             Positioned.fill(
    //               child: Image.asset(
    //                 "images/gambar.png",
    //                 fit: BoxFit.cover,
    //               ),
    //             ),
    //             Positioned(
    //               child: Center(
    //                 child: Container(
    //                   decoration: BoxDecoration(),
    //                   child: Text(
    //                     "Fisika",
    //                     style: TextStyle(
    //                       fontSize: 40,
    //                       // color: Colors.black,
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //             ),
    //           ]),
    //           width: 330,
    //           height: 100,
    //         ),
    //         onPressed: () {
    //           Navigator.push(context, MaterialPageRoute(builder: (context) {
    //             return isi_course();
    //           }));
    //         },
    //       ),
    //     ),
    //     Padding(
    //       padding: const EdgeInsets.all(10),
    //       child: TextButton(
    //         style: ButtonStyle(),
    //         child: Container(
    //           child: Stack(children: [
    //             Padding(
    //               padding: const EdgeInsets.only(top: 20),
    //             ),
    //             Positioned.fill(
    //               child: Image.asset(
    //                 "images/gambar.png",
    //                 fit: BoxFit.cover,
    //               ),
    //             ),
    //             Positioned(
    //               child: Center(
    //                 child: Text(
    //                   "Kimia",
    //                   style: TextStyle(
    //                     fontSize: 40,
    //                     // color: Colors.black
    //                   ),
    //                 ),
    //               ),
    //             ),
    //           ]),
    //           width: 330,
    //           height: 100,
    //         ),
    //         onPressed: () {
    //           Navigator.of(context).pushNamed('/isi_course');
    //         },
    //       ),
    //     ),
    //     Padding(
    //       padding: const EdgeInsets.all(10),
    //       child: TextButton(
    //         child: Container(
    //           child: Stack(children: [
    //             Padding(
    //               padding: const EdgeInsets.only(top: 20),
    //             ),
    //             Positioned.fill(
    //               child: Image.asset(
    //                 "images/gambar.png",
    //                 fit: BoxFit.cover,
    //               ),
    //             ),
    //             Positioned(
    //               child: Center(
    //                 child: Text(
    //                   "Biologi",
    //                   style: TextStyle(fontSize: 40),
    //                 ),
    //               ),
    //             ),
    //           ]),
    //           width: 330,
    //           height: 100,
    //         ),
    //         onPressed: () {
    //           Navigator.of(context).pushNamed('/isi_course');
    //         },
    //       ),
    //     ),
    //     Padding(
    //       padding: const EdgeInsets.all(10),
    //       child: TextButton(
    //         child: Container(
    //           child: Stack(children: [
    //             Padding(
    //               padding: const EdgeInsets.only(top: 20),
    //             ),
    //             Positioned.fill(
    //               child: Image.asset(
    //                 "images/gambar.png",
    //                 fit: BoxFit.cover,
    //               ),
    //             ),
    //             Positioned(
    //               child: Center(
    //                 child: Text(
    //                   "Matematika",
    //                   style: TextStyle(fontSize: 40),
    //                 ),
    //               ),
    //             ),
    //           ]),
    //           width: 330,
    //           height: 100,
    //         ),
    //         onPressed: () {
    //           Navigator.of(context).pushNamed('/isi_course');
    //         },
    //       ),
    //     ),
    //     Padding(
    //       padding: const EdgeInsets.all(10),
    //       child: TextButton(
    //         child: Container(
    //           child: Stack(children: [
    //             Padding(
    //               padding: const EdgeInsets.only(top: 20),
    //             ),
    //             Positioned.fill(
    //               child: Image.asset(
    //                 "images/gambar.png",
    //                 fit: BoxFit.cover,
    //               ),
    //             ),
    //             Positioned(
    //               child: Center(
    //                 child: Text(
    //                   "PKN",
    //                   style: TextStyle(fontSize: 40),
    //                 ),
    //               ),
    //             ),
    //           ]),
    //           width: 330,
    //           height: 100,
    //         ),
    //         onPressed: () {
    //           Navigator.of(context).pushNamed('/isi_course');
    //         },
    //       ),
    //     ),
    //     Padding(
    //       padding: const EdgeInsets.all(10),
    //       child: TextButton(
    //         child: Container(
    //           child: Stack(children: [
    //             Padding(
    //               padding: const EdgeInsets.only(top: 20),
    //             ),
    //             Positioned.fill(
    //               child: Image.asset(
    //                 "images/gambar.png",
    //                 fit: BoxFit.cover,
    //               ),
    //             ),
    //             Positioned(
    //               child: Center(
    //                 child: Text(
    //                   "Fisika",
    //                   style: TextStyle(fontSize: 40),
    //                 ),
    //               ),
    //             ),
    //           ]),
    //           width: 330,
    //           height: 100,
    //         ),
    //         onPressed: () {
    //           Navigator.of(context).pushNamed('/isi_course');
    //         },
    //       ),
    //     ),
    //     Padding(
    //       padding: const EdgeInsets.all(10),
    //       child: TextButton(
    //         child: Container(
    //           child: Stack(children: [
    //             Padding(
    //               padding: const EdgeInsets.only(top: 20),
    //             ),
    //             Positioned.fill(
    //               child: Image.asset(
    //                 "images/gambar.png",
    //                 fit: BoxFit.cover,
    //               ),
    //             ),
    //             Positioned(
    //               child: Center(
    //                 child: Text(
    //                   "Fisika",
    //                   style: TextStyle(fontSize: 40),
    //                 ),
    //               ),
    //             ),
    //           ]),
    //           width: 330,
    //           height: 100,
    //         ),
    //         onPressed: () {
    //           Navigator.of(context).pushNamed('/isi_course');
    //         },
    //       ),
    //     ),
    //   ],
    // );
  