import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:roamly/Widgets/customTripsCard.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/custom_providers.dart';


class PopularPlacesPage extends StatefulWidget {
  const PopularPlacesPage({super.key});

  @override
  State<PopularPlacesPage> createState() => _PopularPlacesPageState();
}

class _PopularPlacesPageState extends State<PopularPlacesPage> {



  int selectedIndex = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Popular places',
          style: GoogleFonts.ptSans(
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: CircleAvatar(
              radius: 30,
              child: Text('AS'),
            ),
          ),
        ],
      ),
      body: Consumer<CityPackageProvider>(builder: (BuildContext context, value, Widget? child) {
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
                          return customChoiceChip(index);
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
                  return CustomTripsCard(cityPackage: cityPackage);
                },
                childCount: value.cityPackages.length,
              ),
            ),
          ],
        );
      },),
    );
  }

  Widget customChoiceChip(int index){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ChoiceChip(
        label: Text(chipTitleList[index],
          style: GoogleFonts.ptSans(
              color: selectedIndex == index ? Colors.white : Colors.black
          ),
        ),
        selected: index == selectedIndex,
        showCheckmark: false,
        selectedColor: Colors.blue,
        onSelected: (selected){
          setState(() {
            selectedIndex = index;
            print(selectedIndex);
          });
        },
      ),
    );
  }

}
