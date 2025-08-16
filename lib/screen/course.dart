// import 'package:flutter/material.dart';
// import '../pages/isi_course.dart';

// class course extends StatelessWidget {
//   course({super.key});

//   @override
//   Widget build(BuildContext context) {
//     var myAppBar = AppBar(
//       title: Text(
//         "Course",
//         style: TextStyle(color: Colors.white, fontSize: 25),
//       ),
//       backgroundColor: Color.fromRGBO(57, 91, 100, 1),
//       elevation: 0,
//       toolbarHeight: 60,
//       actions: <Widget>[
//         Padding(
//           padding: const EdgeInsets.only(bottom: 10, top: 10),
//           child: IconButton(
//               onPressed: () {},
//               icon: Icon(
//                 Icons.search,
//                 color: Colors.white,
//               )),
//         ),
//         Padding(
//           padding: const EdgeInsets.only(bottom: 10, top: 5),
//           child: IconButton(
//               onPressed: () {},
//               icon: Icon(
//                 Icons.notifications,
//                 color: Colors.white,
//               )),
//         ),
//       ],
//     );
//     return Scaffold(
//       appBar: myAppBar,
//       backgroundColor: Color.fromRGBO(165, 201, 202, 1),
//       body: ListView(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(5),
//             child: TextButton(
//               child: Container(
//                 child: Stack(children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 20),
//                   ),
//                   Positioned.fill(
//                     child: Image.network(
//               imageUrl,
//               fit: BoxFit.cover,
//             ),
//                   ),
//                   Positioned(
//                     child: Center(
//                       child: Container(
//                         decoration: BoxDecoration(),
//                         child: Text(
//                           "Fisika",
//                           style: TextStyle(
//                             fontSize: 40,
//                             // color: Colors.black,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ]),
//                 width: 330,
//                 height: 100,
//               ),
//               onPressed: () {
//                 Navigator.push(context, MaterialPageRoute(builder: (context) {
//                   return isi_course();
//                 }));
//               },
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: TextButton(
//               style: ButtonStyle(),
//               child: Container(
//                 child: Stack(children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 20),
//                   ),
//                   Positioned.fill(
//                     child: Image.asset(
//                       "images/gambar.png",
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   Positioned(
//                     child: Center(
//                       child: Text(
//                         "Kimia",
//                         style: TextStyle(
//                           fontSize: 40,
//                           // color: Colors.black
//                         ),
//                       ),
//                     ),
//                   ),
//                 ]),
//                 width: 330,
//                 height: 100,
//               ),
//               onPressed: () {
//                 Navigator.of(context).pushNamed('/isi_course');
//               },
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: TextButton(
//               child: Container(
//                 child: Stack(children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 20),
//                   ),
//                   Positioned.fill(
//                     child: Image.asset(
//                       "images/gambar.png",
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   Positioned(
//                     child: Center(
//                       child: Text(
//                         "Biologi",
//                         style: TextStyle(fontSize: 40),
//                       ),
//                     ),
//                   ),
//                 ]),
//                 width: 330,
//                 height: 100,
//               ),
//               onPressed: () {
//                 Navigator.of(context).pushNamed('/isi_course');
//               },
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: TextButton(
//               child: Container(
//                 child: Stack(children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 20),
//                   ),
//                   Positioned.fill(
//                     child: Image.asset(
//                       "images/gambar.png",
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   Positioned(
//                     child: Center(
//                       child: Text(
//                         "Matematika",
//                         style: TextStyle(fontSize: 40),
//                       ),
//                     ),
//                   ),
//                 ]),
//                 width: 330,
//                 height: 100,
//               ),
//               onPressed: () {
//                 Navigator.of(context).pushNamed('/isi_course');
//               },
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: TextButton(
//               child: Container(
//                 child: Stack(children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 20),
//                   ),
//                   Positioned.fill(
//                     child: Image.asset(
//                       "images/gambar.png",
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   Positioned(
//                     child: Center(
//                       child: Text(
//                         "PKN",
//                         style: TextStyle(fontSize: 40),
//                       ),
//                     ),
//                   ),
//                 ]),
//                 width: 330,
//                 height: 100,
//               ),
//               onPressed: () {
//                 Navigator.of(context).pushNamed('/isi_course');
//               },
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: TextButton(
//               child: Container(
//                 child: Stack(children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 20),
//                   ),
//                   Positioned.fill(
//                     child: Image.asset(
//                       "images/gambar.png",
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   Positioned(
//                     child: Center(
//                       child: Text(
//                         "Fisika",
//                         style: TextStyle(fontSize: 40),
//                       ),
//                     ),
//                   ),
//                 ]),
//                 width: 330,
//                 height: 100,
//               ),
//               onPressed: () {
//                 Navigator.of(context).pushNamed('/isi_course');
//               },
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: TextButton(
//               child: Container(
//                 child: Stack(children: [
//                   Padding(
//                     padding: const EdgeInsets.only(top: 20),
//                   ),
//                   Positioned.fill(
//                     child: Image.asset(
//                       "images/gambar.png",
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   Positioned(
//                     child: Center(
//                       child: Text(
//                         "Fisika",
//                         style: TextStyle(fontSize: 40),
//                       ),
//                     ),
//                   ),
//                 ]),
//                 width: 330,
//                 height: 100,
//               ),
//               onPressed: () {
//                 Navigator.of(context).pushNamed('/isi_course');
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }