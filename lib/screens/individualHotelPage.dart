import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/hotel.dart';
import 'package:roamly/screens/bookHotelNowPage.dart';


class IndividualHotelPage extends StatefulWidget {

  Hotel hotel;

  IndividualHotelPage({super.key,required this.hotel});

  @override
  State<IndividualHotelPage> createState() => _IndividualHotelPageState();
}

class _IndividualHotelPageState extends State<IndividualHotelPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              height: 25,
            ),
            Container(
              height: 350,

              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(cardBorderRadius),
                      image: DecorationImage(
                        image: Image.network(widget.hotel.hotelImage).image,
                        fit: BoxFit.cover,

                      ),
                    ),
                  ),

                  Positioned(
                    top: 10,
                    left: 10,
                    child: IconButton.filledTonal(
                      onPressed: (){
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.arrow_back),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              // height: 100,
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(widget.hotel.hotelName,
                  style: GoogleFonts.ptSans(
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                  ),
                ),
                subtitle: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.location_on_outlined,size: 20,),
                    Expanded(
                      child: GestureDetector(
                        onTap: (){
                          // Navigator.push(context, MaterialPageRoute(builder: (context)=> GoogleMaps(lat: widget.hotel.hotelLat, long: widget.hotel.hotelLong,)));
                        },
                        child: Text(widget.hotel.hotelLocation,
                          style: GoogleFonts.ptSans(),

                        ),
                      ),
                    )
                  ],
                ),
                trailing: Container(
                  width: 60,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.star,size:25,color: Colors.amber,),
                      Text('${widget.hotel.hotelRating}',
                        textAlign: TextAlign.start,
                        style: GoogleFonts.ptSans(
                          fontSize: 16,

                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            Container(
              // height: 100,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      customAmenitiesCard(Icons.bed,widget.hotel.amenities[0]),
                      customAmenitiesCard(Icons.food_bank_outlined,widget.hotel.amenities[1]),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      customAmenitiesCard(Icons.bed,widget.hotel.amenities[2]),
                      customAmenitiesCard(Icons.food_bank_outlined,widget.hotel.amenities[3]),
                    ],
                  ),

                ],
              ),
            ),

            Container(

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Nearby Attractions',
                    style: GoogleFonts.ptSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700
                    ),
                  ),
                  Container(
                    alignment: Alignment.topCenter,
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: widget.hotel.nearbyAttractions.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (BuildContext context, int index) {
                        return Container(

                          child: Text(widget.hotel.nearbyAttractions[index],
                            style: GoogleFonts.ptSans(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            Container(
              height: 80,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  RichText(
                    text: TextSpan(
                      style: GoogleFonts.ptSans(
                        color: Colors.black
                      ),
                      children: [
                        TextSpan(
                          text: 'Total Amount \n',
                        ),
                        TextSpan(
                          text: '$gBPSign ${widget.hotel.hotelPrice} ',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Colors.blue
                          )
                        ),
                        TextSpan(
                          text: 'per night',
                        ),
                      ]
                    ),
                  ),
                  
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue
                    ),
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=> BookHotelNowPage(hotel: widget.hotel)));
                    },
                    child: Text('Book Now',
                      style: GoogleFonts.ptSans(
                          color: Colors.white
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget customAmenitiesCard(IconData icon, String title){
    return Container(
      width: 120,
      height: 100,
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(icon),
            Text(title,
              style: GoogleFonts.ptSans(
                fontWeight: FontWeight.w600,
              ),
            )
          ],
        ),
      ),
    );
  }

}
