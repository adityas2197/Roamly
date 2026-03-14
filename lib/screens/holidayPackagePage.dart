import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:roamly/Widgets/customPopularHotels.dart';
import 'package:roamly/Widgets/customPopularPlacesCard.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/custom_providers.dart';

class HolidayPackagesPage extends StatefulWidget {
  const HolidayPackagesPage({super.key});

  @override
  State<HolidayPackagesPage> createState() => _HolidayPackagesPageState();
}

class _HolidayPackagesPageState extends State<HolidayPackagesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Holiday Packages'),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 10
        ),
        child: ListView(
          children: [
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

                      TextButton(onPressed: null, child: Text(''))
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

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Popular Hotels',
                  style: sectionTitleTextStyle,
                ),

                TextButton(onPressed: null, child: Text(''))
              ],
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
