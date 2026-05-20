import 'package:flutter/material.dart';

import 'home_page.dart';
import 'favorite_page.dart';
import 'profile_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() =>
      _MainPageState();
}

class _MainPageState
    extends State<MainPage> {

  int selectedIndex = 0;

  final List<Widget> pages = [

    HomePage(),

    FavoritePage(),

    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,

      body: pages[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(

        backgroundColor: Colors.black,

        selectedItemColor:
            const Color(0xFFFF443A),

        unselectedItemColor:
            Colors.white54,

        currentIndex: selectedIndex,

        type: BottomNavigationBarType.fixed,

        onTap: (index) {

          setState(() {

            selectedIndex = index;

          });
        },

        items: const [

          BottomNavigationBarItem(

            icon: Icon(Icons.home),

            label: 'Beranda',
          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.favorite),

            label: 'Favorit',
          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.person),

            label: 'Profil',
          ),
        ],
      ),
    );
  }
}