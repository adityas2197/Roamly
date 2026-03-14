import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:roamly/Widgets/customCategoriesCard.dart';
import 'package:roamly/Widgets/customPopularHotels.dart';
import 'package:roamly/Widgets/customPopularPlacesCard.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/custom_providers.dart';
import 'package:roamly/screens/travelChatBot.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  void initState() {

    super.initState();
    Provider.of<LocationProvider>(context,listen: false).determinePosition();
    Provider.of<HotelProvider>(context,listen: false).loadHotelsFromAssets('assets/hotels.json');
    Provider.of<CityPackageProvider>(context,listen: false).loadCityPackagesFromAssets('assets/citydata.json');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size(MediaQuery.of(context).size.width, 60),
          child: Consumer<UserDataProvider>(
            builder: (BuildContext context, value, Widget? child) {
              return AppBar(
                leadingWidth: 80,
                leading: CircleAvatar(
                  radius: 25,
                  backgroundImage: value.user.imageUrl == null ? Image.asset('assets/phone_icon.png').image : Image.network(value.user.imageUrl!).image,
                  // child: Text('${value.user.name?[0]}'),

                ),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [


                    Text(
                      value.user.name == null ? 'Hi,Aditya' : 'Hi,${value.user.name}',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.location_on_outlined,
                          size: 15,
                        ),
                        SizedBox(
                          width: 5,
                        ),

                        Consumer<LocationProvider>(builder: (BuildContext context, value, Widget? child) {
                          return Text(value.currentCity,
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700
                              ),
                            );
                          },
                        )
                      ],
                    ),
                  ],
                ),
                actions: [
                  SizedBox(
                    width: 20,
                  ),
                  // IconButton(onPressed: (){}, icon: Icon(Icons.search)),
                ],
              );
            },
          ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 8),
        child: ListView(
          // padding: EdgeInsets.zero,
          children: [
            CarouselSlider.builder(
              itemCount: 3,
              itemBuilder: (BuildContext context, int index, int realIndex) {
                return Stack(
                  children: [
                    Container(
                      height: 200,
                      width: 310,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(cardBorderRadius)
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Card(
                        margin: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(cardBorderRadius)),
                        child: Image.asset('assets/london2.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      height: 200,
                      width: 310,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.black45,
                            Colors.transparent,
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter
                        ),
                        borderRadius: BorderRadius.circular(cardBorderRadius),
                      ),
                    )
                  ],
                );
              },
              options: CarouselOptions(
                initialPage: 0,
                reverse: false,
                autoPlay: true,
                enableInfiniteScroll: false,
                viewportFraction: 0.85,
                padEnds: false
              ),


            ),

            Container(
              height: 200,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Categories',
                        style: sectionTitleTextStyle,
                      ),

                      TextButton(onPressed: (){}, child: Text('See more'))
                    ],
                  ),

                  Expanded(
                    child: ListView.builder(
                      itemCount: categoriesTitles.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (BuildContext context, int index) {
                        return CustomCategoriesCard(index: index);
                      },
                    ),
                  )
                ],
              ),
            ),

            Container(
              height: 225,

              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Popular Places',
                        style: sectionTitleTextStyle,
                      ),

                      TextButton(onPressed: (){}, child: Text('See more'))
                    ],
                  ),

                  Expanded(
                    child: Consumer<CityPackageProvider>(
                      builder: (BuildContext context, value, Widget? child) {
                        return ListView.builder(
                          itemCount: value.cityPackages.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (BuildContext context, int index) {

                            final cityPackage = value.cityPackages[index];

                            return CustomPopularPlacesCard(cityPackage: cityPackage);
                          },
                        );
                      },
                    ),
                  )
                ],
              ),
            ),

            Consumer<HotelProvider>(
              builder: (BuildContext context, value, Widget? child) {

                // print(value.hotels);

                return ListView.builder(
                  itemCount: value.hotels.length,
                  // itemCount: 3,
                  primary: false,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {

                    final hotel = value.hotels[index];

                    return CustomPopularHotels(hotel: hotel);
                  },
                );

              },
            )
          ],
        ),
      ),
    );
  }




}