import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roamly/constants.dart';


class CustomChoiceChip extends StatefulWidget {

  int index;

  CustomChoiceChip({super.key,required this.index});

  @override
  State<CustomChoiceChip> createState() => _CustomChoiceChipState();
}

class _CustomChoiceChipState extends State<CustomChoiceChip> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return customChoiceChip();
  }

  Widget customChoiceChip(){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ChoiceChip(
        label: Text(chipTitleList[widget.index],
          style: GoogleFonts.ptSans(
              color: widget.index == selectedIndex ? Colors.white : Colors.black
          ),
        ),
        selected: selectedIndex == widget.index,
        showCheckmark: false,
        selectedColor: Colors.blue,
        onSelected: (selected){
          setState(() {
            widget.index = selectedIndex;
            print(selectedIndex);
          });
        },
      ),
    );
  }

}
