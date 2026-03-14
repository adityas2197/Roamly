import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:roamly/screens/homepage.dart';
import 'package:roamly/screens/planhomepage.dart';
import 'package:roamly/screens/popularplaces.dart';
import 'package:roamly/screens/profilepage.dart';



class NavScreen extends StatefulWidget {
  const NavScreen({super.key});

  @override
  State<NavScreen> createState() => _NavScreenState();
}

class _NavScreenState extends State<NavScreen> {

  int selectedIndex = 0;

  bool isBack = false;

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Center(
          child: indexedItems.elementAt(selectedIndex),
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            // BottomNavigationBarItem(
            //   icon: Icon(CupertinoIcons.calendar_badge_plus),
            //   label: 'Plan',
            // ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Popular',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
          currentIndex: selectedIndex,
          unselectedItemColor: Colors.black,
          selectedItemColor: Colors.amber[800],
          onTap: onItemTapped,
        ),
      ),
    );
  }


  List<Widget> indexedItems = [
    MyHomePage(),
    // PlanHomePage(),
    PopularPlacesPage(),
    ProfilePage()
  ];


}
