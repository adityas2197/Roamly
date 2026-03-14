import 'package:flutter/material.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/screens/flightsPage.dart';
import 'package:roamly/screens/holidayPackagePage.dart';
import 'package:roamly/screens/hotelsListPage.dart';
import 'package:roamly/screens/tripsListPage.dart';


class CustomCategoriesCard extends StatefulWidget {

  int index;

  CustomCategoriesCard({super.key,required this.index});

  @override
  State<CustomCategoriesCard> createState() => _CustomCategoriesCardState();
}

class _CustomCategoriesCardState extends State<CustomCategoriesCard> {
  @override
  Widget build(BuildContext context) {
    return customCategoriesCard(widget.index);
  }

  List<String> imageUrls = [
    'assets/title_icons/hotels.png',
    'assets/title_icons/trips.png',
    'assets/title_icons/flights.png',
    'assets/title_icons/holiday_packages.png'
  ];

  List<Widget> nextPageList = [
    HotelsListPage(),
    TripsListPage(),
    BookFlightPage(),
    HolidayPackagesPage(),
  ];


  Widget customCategoriesCard(int index) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>nextPageList[index]));
      },
      child: Column(
        children: [
          Container(
            height: 100,
            width: 100,
            child: Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(cardBorderRadius)
              ),
              child: Container(
                height: 30,
                width: 30,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  image: DecorationImage(image: Image.asset(imageUrls[index],
                    fit: BoxFit.cover,
                    cacheHeight: 40,
                    cacheWidth: 40,
                  ).image)
                ),
              ),
            ),
          ),
          Text(categoriesTitles[index],
            style: cardTitleTextStyle,
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }

}
