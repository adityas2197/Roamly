import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomPassengerListTile extends StatefulWidget {

  String title;
  int passengerNumber;

  CustomPassengerListTile({super.key,required this.title,required this.passengerNumber});

  @override
  State<CustomPassengerListTile> createState() => _CustomPassengerListTileState();
}

class _CustomPassengerListTileState extends State<CustomPassengerListTile> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(widget.title,
        style: GoogleFonts.ptSans(),
      ),
      trailing: Container(
        width: 110,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              onPressed: widget.passengerNumber == 0 ? null : (){
                setState(() {
                  widget.passengerNumber--;
                });
              },
              icon: Icon(CupertinoIcons.minus_circle),
            ),
            Text('${widget.passengerNumber}',
              style: GoogleFonts.ptSans(
                fontSize: 16,
              ),
            ),
            IconButton(
              onPressed: widget.passengerNumber == 4 ? null : (){
                setState(() {
                  widget.passengerNumber++;
                });
              },
              icon: Icon(CupertinoIcons.add_circled),
            ),
          ],
        ),
      ),
    );
  }
}
