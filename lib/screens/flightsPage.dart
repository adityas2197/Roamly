import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:roamly/Widgets/customPassangerListTile.dart';
import 'package:roamly/Widgets/customTextFormField.dart';
import 'package:roamly/constants.dart';

class BookFlightPage extends StatefulWidget {
  const BookFlightPage({super.key});

  @override
  State<BookFlightPage> createState() => _BookFlightPageState();
}

class _BookFlightPageState extends State<BookFlightPage> {

  TextEditingController startingPointController = TextEditingController();
  TextEditingController endPointController = TextEditingController();
  TextEditingController selectDateController = TextEditingController();

  DateTime? selectedDate;

  


  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        selectDateController.text = DateFormat('yyyy-MM-dd').format(selectedDate!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: (){
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back),
          ),
          title: Text('Search for flights',
            style: GoogleFonts.ptSans(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PreferredSize(
                preferredSize: Size(300, 100),
                child: TabBar(
                  dividerColor: Colors.transparent,
                  tabs: [
                    Tab(
                      text: 'One-way',
                    ),
                    Tab(
                      text: 'Return',
                    ),
                  ],
                ),
              ),

              Container(
                height: 300,
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: TabBarView(
                  children: [
                    oneWayTicketBooking(),
                    returnTicketBooking(),

                  ],
                ),
              ),
              
              Container(
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue
                  ),
                  onPressed: (){},
                  child: Text('Search',
                    style: GoogleFonts.ptSans(
                      color: Colors.white
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }


  Widget oneWayTicketBooking(){
    return Container(
      height: 300,
      // color: Colors.red,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [

          SizedBox(
            height: 20,
          ),

          Row(
            children: [
              Expanded(
                child: CustomTextFormField(
                  controller: startingPointController,
                  hintText: 'From',
                  inputType: TextInputType.text,
                  isEnabled: true,
                ),
              ),

              SizedBox(
                width: 10,
              ),

              IconButton(onPressed: (){}, icon: Icon(CupertinoIcons.arrow_swap)),
              SizedBox(
                width: 10,
              ),

              Expanded(
                child: CustomTextFormField(
                  controller: endPointController,
                  hintText: 'To',
                  inputType: TextInputType.text,
                  isEnabled: true,
                ),
              ),
            ],
          ),

          SizedBox(
            height: 20,
          ),

          TextFormField(
            controller: selectDateController,
            decoration: InputDecoration(
              labelText: 'select date',
              suffixIcon: Icon(Icons.calendar_today),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(cardBorderRadius)
              )
            ),
            readOnly: true,
            onTap: () => selectDate(context),
            // validator: widget.validator,
          ),
          SizedBox(
            height: 20,
          ),

          Card(
            elevation: 0,
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 18.0,horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: (){
                        customFlightClassBottomSheet();
                    
                      },
                      child: Text(selectClass,
                        style: GoogleFonts.ptSans(),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: (){
                        customPassengerBottomSheet();
                    
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(Icons.man),
                          Text('$adult',
                            style: GoogleFonts.ptSans(),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Icon(Icons.escalator_warning),
                          Text('$child',
                            style: GoogleFonts.ptSans(),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Icon(Icons.stroller_outlined),
                          Text('$adult',
                            style: GoogleFonts.ptSans(),
                          ),
                        ],
                      ),
                    ),
                  ),




                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
  Widget returnTicketBooking(){
    return Container(
      height: 300,
      // color: Colors.red,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [

          SizedBox(
            height: 20,
          ),

          Row(
            children: [
              Expanded(
                child: CustomTextFormField(
                  controller: endPointController,
                  hintText: 'From',
                  inputType: TextInputType.text,
                  isEnabled: true,
                ),
              ),

              SizedBox(
                width: 10,
              ),

              IconButton(onPressed: (){}, icon: Icon(CupertinoIcons.arrow_swap)),
              SizedBox(
                width: 10,
              ),

              Expanded(
                child: CustomTextFormField(
                  controller: startingPointController,
                  hintText: 'To',
                  inputType: TextInputType.text,
                  isEnabled: true,
                ),
              ),
            ],
          ),

          SizedBox(
            height: 20,
          ),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: selectDateController,
                  decoration: InputDecoration(
                    labelText: 'Start',
                    suffixIcon: Icon(Icons.calendar_today),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(cardBorderRadius)
                    )
                  ),
                  readOnly: true,
                  onTap: () => selectDate(context),
                  // validator: widget.validator,
                ),
              ),
              SizedBox(
                width: 10,
              ),
              Chip(
                padding: EdgeInsets.all(2),
                label: Text('8 days',
                  style: GoogleFonts.ptSans(
                    fontSize: 8,
                  ),
                ),
              ),
              SizedBox(
                width: 10,
              ),
              Expanded(
                child: TextFormField(
                  controller: selectDateController,
                  decoration: InputDecoration(
                    labelText: 'return',
                    suffixIcon: Icon(Icons.calendar_today),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(cardBorderRadius)
                    )
                  ),
                  readOnly: true,
                  onTap: () => selectDate(context),
                  // validator: widget.validator,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 20,
          ),

          Card(
            elevation: 0,
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 18.0,horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: (){
                        customFlightClassBottomSheet();

                      },
                      child: Text(selectClass,
                        style: GoogleFonts.ptSans(),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: (){
                        customPassengerBottomSheet();

                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(Icons.man),
                          Text('$adult',
                            style: GoogleFonts.ptSans(),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Icon(Icons.escalator_warning),
                          Text('$child',
                            style: GoogleFonts.ptSans(),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Icon(Icons.stroller_outlined),
                          Text('$adult',
                            style: GoogleFonts.ptSans(),
                          ),
                        ],
                      ),
                    ),
                  ),




                ],
              ),
            ),
          ),

        ],
      ),
    );
  }

  customFlightClassBottomSheet() {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      builder: (BuildContext context) {
        return Container(
          height: 400,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [

              SizedBox(
                height: 10,
              ),

              Stack(
                children: [
                  Center(
                    child: Text('Class',
                      style: GoogleFonts.ptSans(
                          fontSize: 16
                      ),
                    ),
                  ),

                  Positioned(
                    left: 15,
                    child: GestureDetector(
                      onTap: (){
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.close),
                    ),
                  )
                ],
              ),

              Divider(
                indent: 10,
                endIndent: 10,
              ),

              Expanded(
                child: ListView.separated(

                  itemCount: flightClassTitleList.length,
                  itemBuilder: (BuildContext context, int index) {
                    return GestureDetector(
                      onTap: (){
                        setState(() {
                          selectClass = flightClassTitleList[index];
                          index = selectedIndex;
                        });

                        Navigator.pop(context);
                      },
                      child: ListTile(
                        title: Text(flightClassTitleList[index]),
                        trailing: index == selectedIndex ? Icon(CupertinoIcons.check_mark) : SizedBox.shrink(),
                      ),
                    );
                  },
                  shrinkWrap: true,
                  separatorBuilder: (BuildContext context, int index) {
                    return Divider(
                      indent: 10,
                      endIndent: 10,
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  customPassengerBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 350,
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              SizedBox(
                height: 10,
              ),

              Stack(
                children: [
                  Center(
                    child: Text('Passangers',
                      style: GoogleFonts.ptSans(
                        fontSize: 16
                      ),
                    ),
                  ),

                  Positioned(
                    left: 10,
                    child: GestureDetector(
                      onTap: (){
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.close),
                    ),
                  )
                ],
              ),

              Divider(
                indent: 10,
                endIndent: 10,
              ),

              Container(
                child: Column(
                  children: [
                    CustomPassengerListTile(title: 'Adult', passengerNumber: adult),
                    Divider(
                      indent: 10,
                      endIndent: 10,
                    ),

                    CustomPassengerListTile(title: 'Children', passengerNumber: child),
                    Divider(
                      indent: 10,
                      endIndent: 10,
                    ),
                    CustomPassengerListTile(title: 'Infants', passengerNumber: infants),
                  ],
                ),
              ),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero
                  )
                ),
                onPressed: (){},
                child: Text('Save',
                  style: GoogleFonts.ptSans(
                    color: Colors.white
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }

}
