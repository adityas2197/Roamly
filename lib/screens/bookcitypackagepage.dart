import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:roamly/Widgets/customTextFormField.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/citypackage.dart';
import 'package:roamly/custom_classes/custom_providers.dart';
import 'package:roamly/custom_classes/hotel.dart';
import 'package:roamly/custom_classes/tripDetails.dart';
import 'package:roamly/screens/paymentscreenpage.dart';
import 'package:roamly/stripe_services.dart';

class BookCityPackgePage extends StatefulWidget {

  CityPackage cityPackage;

  BookCityPackgePage({super.key,required this.cityPackage});

  @override
  State<BookCityPackgePage> createState() => _BookCityPackgePageState();
}

class _BookCityPackgePageState extends State<BookCityPackgePage> {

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
        title: Text('Review Trip',
          style: GoogleFonts.ptSans(),
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: ListView(
          // crossAxisAlignment: CrossAxisAlignment.stretch,
          // mainAxisAlignment: MainAxisAlignment.start,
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
                        title: Text(widget.cityPackage.cityName,
                          style: GoogleFonts.ptSans(
                            fontSize: 18,
                          ),
                        ),
                        subtitle: Text(widget.cityPackage.countryName,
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

            Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text('Customer 1 Details',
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
            Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text('Customer 2 Details',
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

                    SizedBox(
                      height: 60,
                    )
                  ],
                ),
              ),
            ),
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
                          text: '$gBPSign ${widget.cityPackage.packagePrice * int.parse(pickedDateRange)} ',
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
                onPressed: (){

                  int totalPrice = widget.cityPackage.packagePrice.round() * int.parse(pickedDateRange) * 100;

                  StripeService().makePayment(totalPrice, "GBP",context);
                  TripDetails newTripDetails = TripDetails(
                    hotelOrCityName: widget.cityPackage.cityName,
                    location: widget.cityPackage.countryName,

                    price: widget.cityPackage.packagePrice,
                  );

                  Provider.of<TripDetailsProvider>(context,listen: false).addTripDetails(newTripDetails);


                }, child: Text('Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }



}
