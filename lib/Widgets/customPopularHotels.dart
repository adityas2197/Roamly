import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:roamly/Widgets/customRatingBar.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/custom_providers.dart';
import 'package:roamly/custom_classes/hotel.dart';
import 'package:roamly/screens/individualHotelPage.dart';


class CustomPopularHotels extends StatefulWidget {

  Hotel hotel;

  CustomPopularHotels({super.key, required this.hotel});

  @override
  State<CustomPopularHotels> createState() => _CustomPopularHotelsState();
}

class _CustomPopularHotelsState extends State<CustomPopularHotels> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> IndividualHotelPage(hotel: widget.hotel,)));
      },
      child: Container(
        height: 125,
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(cardBorderRadius),
          ),
          // color: Colors.blue,
          child: Row(

            children: [
              Container(
                width: 125,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(cardBorderRadius),
                  image: DecorationImage(
                      image: Image.network(widget.hotel.hotelImage).image,
                      fit: BoxFit.cover

                  ),

                ),
              ),

              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: Text(widget.hotel.hotelName,
                          style: sectionTitleTextStyle,
                          textAlign: TextAlign.start,
                        ),
                      ),

                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(Icons.location_on_outlined,size: 15,),
                            SizedBox(width: 5,),
                            Expanded(
                              child: Text(widget.hotel.hotelLocation,
                                overflow: TextOverflow.fade,
                                maxLines: 1,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Expanded(
                        child: Container(

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomRatingBar(rating: widget.hotel.hotelRating),

                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text('$gBPSign''${widget.hotel.hotelPrice}'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}
