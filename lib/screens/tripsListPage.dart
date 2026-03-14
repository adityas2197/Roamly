import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:roamly/Widgets/customChoiceChip.dart';
import 'package:roamly/Widgets/customTripsCard.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/custom_providers.dart';

class TripsListPage extends StatefulWidget {
  const TripsListPage({super.key});

  @override
  State<TripsListPage> createState() => _TripsListPageState();
}

class _TripsListPageState extends State<TripsListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back)),
        title: Text('Trips',
          style: GoogleFonts.ptSans(

          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Consumer<CityPackageProvider>(
          builder: (BuildContext context, value, Widget? child) {
            return CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 10),
                        TextFormField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(cardBorderRadius),
                            ),
                            hintText: 'Search',
                            hintStyle: cardTitleTextStyle,
                          ),
                        ),
                        SizedBox(height: 2),
                        Container(
                          height: 100,
                          child: ListView.builder(
                            padding: EdgeInsets.zero,
                            scrollDirection: Axis.horizontal,
                            itemCount: chipTitleList.length,
                            itemBuilder: (BuildContext context, int index) {
                              return CustomChoiceChip(index: index);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                        (BuildContext context, int index) {

                          final cityPackage = value.cityPackages[index];

                      return CustomTripsCard(cityPackage: cityPackage,);
                    },
                    childCount: value.cityPackages.length,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
