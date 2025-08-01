import 'package:flutter/material.dart';
import 'package:home_screen_movies/witgets/home_page.dart';
import 'package:home_screen_movies/witgets/search_page.dart';

class HomeScreenMovies extends StatefulWidget {
  const HomeScreenMovies({super.key});

  @override
  State<HomeScreenMovies> createState() => _HomeScreenMoviesState();
}

class _HomeScreenMoviesState extends State<HomeScreenMovies> {
  int selectedIndex = 0;
  List<Widget> Pages = [
    HomePage(),
    SearchPage(),
    Container(color: Colors.deepOrangeAccent, child: Text("Browse")),
    Container(color: Colors.greenAccent, child: Text("Watchlist")),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff121312),
      body: Pages[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) => setState(() => selectedIndex = index),

        showUnselectedLabels: true,
        backgroundColor: Color(0xff1A1A1A),
        selectedItemColor: Color(0xffFFA90A),
        unselectedItemColor: Color(0xffC6C6C6),
        // fixedColor: Colors.blue,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
            icon: Icon(Icons.movie_sharp),
            label: "Browse",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_rounded),
            label: "Watchlist",
          ),
        ],
      ),

      
    );
  }
}
