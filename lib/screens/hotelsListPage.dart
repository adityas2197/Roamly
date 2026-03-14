import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:roamly/Widgets/customPopularHotels.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/custom_providers.dart';

class HotelsListPage extends StatefulWidget {
  const HotelsListPage({super.key});

  @override
  State<HotelsListPage> createState() => _HotelsListPageState();
}

class _HotelsListPageState extends State<HotelsListPage> {

  TextEditingController searchTextController = TextEditingController();


  @override
  void initState() {

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back)),
        title: Text('Hotels',
          style: GoogleFonts.ptSans(

          ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Container(
              height: 50,
              child: TextFormField(
                controller: searchTextController,
                decoration: InputDecoration(
                  labelText: 'Search',
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.clear),
                    onPressed: () {
                      searchTextController.clear();

                      setState(() {});
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(cardBorderRadius),
                  ),
                ),
                onChanged: (value) {

                  print('Search term: $value');

                  setState(() {

                  });
                },
              ),
            ),

            SizedBox(
              height: 15,
            ),

            Expanded(
              child: Consumer<HotelProvider>(
                builder: (BuildContext context, value, Widget? child) {
                  return ListView.builder(
                    itemBuilder: (BuildContext context, int index) {

                      final hotel = value.hotels[index];

                      return CustomPopularHotels(hotel: hotel);
                    },
                    itemCount: 10,

                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
