import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'package:roamly/Widgets/customTextFormField.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/citypackage.dart';
import 'package:roamly/custom_classes/custom_providers.dart';
import 'package:roamly/custom_classes/hotel.dart';
import 'package:roamly/custom_classes/tripDetails.dart';
import 'package:roamly/stripe_services.dart';

class BookHotelNowPage extends StatefulWidget {

  Hotel hotel;

  BookHotelNowPage({super.key,required this.hotel});

  @override
  State<BookHotelNowPage> createState() => _BookHotelNowPageState();
}

class _BookHotelNowPageState extends State<BookHotelNowPage> {

  DateTimeRange? _selectedDateRange;
  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  String formattedDate = 'Select Date';
  String pickedEndDate = 'Select Date';
  String pickedStartDate = 'Select Date';
  String pickedDateRange = '1';



  @override
  void initState() {
    super.initState();



  }

  Future<void> selectDateRange(BuildContext context) async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
      initialDateRange: _selectedDateRange,
    );
    if (picked != null && picked != _selectedDateRange) {
      setState(() {
        _selectedDateRange = picked;
        pickedStartDate = DateFormat('dd-MM-yyyy').format(picked.start);
        pickedEndDate = DateFormat('dd-MM-yyyy').format(picked.end);
        pickedDateRange = '${picked.duration.inDays} Days';

      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Review Booking',
          style: GoogleFonts.ptSans(),
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: ListView(
          // crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 250,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(widget.hotel.hotelName,
                          style: GoogleFonts.ptSans(
                            fontSize: 18,
                          ),
                        ),
                        subtitle: Text(widget.hotel.hotelLocation,
                          style: GoogleFonts.ptSans(
                          ),
                        ),
                      ),
                      Divider(),

                      GestureDetector(
                        onTap: (){
                          selectDateRange(context);
                        },
                        child: Container(
                          height: 80,
                          child: Row(

                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [

                              Expanded(
                                child: Card(
                                  color: Colors.white,
                                  elevation: 2,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(pickedStartDate,
                                      style: GoogleFonts.ptSans(
                                        fontWeight: FontWeight.w700,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),

                                ),
                              ),
                              Chip(
                                side: BorderSide.none,
                                backgroundColor: Colors.white,
                                  label: Text(pickedDateRange,
                                style: GoogleFonts.ptSans(
                                  fontWeight: FontWeight.w600,
                                ),
                              )),
                              Expanded(
                                child: Card(
                                  color: Colors.white,
                                  elevation: 2,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(pickedEndDate,
                                      style: GoogleFonts.ptSans(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              // Expanded(child: customTextFormField(startDateController)),

                              //
                              // Expanded(child: customTextFormField(endDateController)),
                            ],
                          ),
                        ),
                      ),

                      Divider(),

                      Consumer<LocationProvider>(
                        builder: (BuildContext context, value, Widget? child) {
                          return Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 8
                            ),
                              alignment: Alignment.centerLeft,
                              child: RichText(
                                textAlign: TextAlign.start,
                                text: TextSpan(
                                    style: GoogleFonts.ptSans(
                                      color: Colors.black,
                                    ),
                                    children: [
                                      TextSpan(
                                          text: '2 Guests: ',
                                          style: TextStyle(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 18
                                          )
                                      ),
                                      TextSpan(
                                          text: ' 2 Adults',
                                          style: TextStyle(
                                              fontSize: 18
                                          )
                                      ),
                                      TextSpan(
                                          text: ' from ${value.currentCity}',
                                          style: TextStyle(
                                              fontSize: 18
                                          )
                                      ),

                                    ]
                                ),
                              ),
                            );
                        },
                      ),

                    ],
                  ),
                ),
              ),
            ),

            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text('Customer Details',
                        style: GoogleFonts.ptSans(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Divider(),
                      CustomTextFormField(
                        controller: nameController,
                        hintText: 'Name',
                        inputType: TextInputType.text,
                        isEnabled: true,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      CustomTextFormField(
                        controller: emailController,
                        hintText: 'Email ID',
                        inputType: TextInputType.text,
                        isEnabled: true,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      CustomTextFormField(
                        controller: mobileNumberController,
                        hintText: 'Contact Number',
                        inputType: TextInputType.text,
                        isEnabled: true,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      CustomTextFormField(
                        controller: cityController,
                        hintText: 'City',
                        inputType: TextInputType.text,
                        isEnabled: true,
                      ),


                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
      bottomSheet: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        height: 80,
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: GoogleFonts.ptSans(
                    color: Colors.black,
                  ),
                  children: [
                    TextSpan(
                      text: '$gBPSign ${widget.hotel.hotelPrice * int.parse(pickedDateRange)} ',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 22,
                      )
                    ),
                    TextSpan(
                      text: 'x $pickedDateRange (days)'
                    )
                  ]
                ),
              ),
            ),
            Expanded(
              child: ElevatedButton(
                onPressed: () {

                  int totalPrice = widget.hotel.hotelPrice.round() * int.parse(pickedDateRange) * 100;

                  if(nameController.text.isNotEmpty || emailController.text.isNotEmpty || mobileNumberController.text.isNotEmpty){
                    StripeService().makePayment(totalPrice, "GBP",context);

                    TripDetails newTripDetails = TripDetails(
                      hotelOrCityName: widget.hotel.hotelName,
                      location: widget.hotel.hotelLocation,

                      price: widget.hotel.hotelPrice,
                    );

                    Provider.of<TripDetailsProvider>(context,listen: false).addTripDetails(newTripDetails);

                  }
                  else{
                    customAlert(AlertType.error, 'Roamly', 'Please enter customer details',
                            (){});
                  }



                  // makePayment(totalPrice, "GBP");
                },
                child: Text('Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  customAlert(AlertType alertType,String alertTitle,String alertDesc,Function() onTap){
    Alert(
      context: context,
      type: alertType,
      title:alertTitle,
      desc: alertDesc,
    ).show();
  }

}
