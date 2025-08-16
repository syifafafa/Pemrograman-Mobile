import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:tugas_minggu2/screen/book_overview_screen.dart';
import 'package:tugas_minggu2/screen/home.dart';
import 'package:tugas_minggu2/screen/course.dart';
import 'profile.dart';

class Menu extends StatefulWidget {
  List pages = [
    home(),
    book_overview_screen(),
    profile(),
  ];
  Menu({super.key});

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  int _selectedNavbar = 0;

  void _changeSelectedNavBar(int index) {
    setState(() {
      _selectedNavbar = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(child: widget.pages[_selectedNavbar]),
        bottomNavigationBar: Container(
          color: const Color.fromRGBO(57, 91, 100, 1),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
            child: GNav(
              backgroundColor: const Color.fromRGBO(57, 91, 100, 1),
              color: const Color.fromRGBO(231, 246, 242, 1),
              tabBackgroundColor: Color.fromRGBO(165, 201, 202, 1),
              padding: EdgeInsets.all(20),
              tabs: const <GButton>[
                GButton(
                  icon: Icons.home,
                  text: "Beranda",
                ),
                GButton(
                  icon: Icons.menu_book,
                  text: "Courses",
                ),
                GButton(
                  icon: Icons.person_outline_rounded,
                  text: "Me",
                ),
              ],
              onTabChange: (
                _selectedNavbar,
              ) {
                _changeSelectedNavBar(_selectedNavbar);
              },
            ),
          ),
        ));
  }
}
