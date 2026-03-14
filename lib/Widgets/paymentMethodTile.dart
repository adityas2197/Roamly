import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roamly/constants.dart';

class PaymentCardDetails extends StatefulWidget {
  String cardNumber;
  String expiryDate;
  String cvvNumber;
  String nameOnCard;

  PaymentCardDetails({super.key,required this.cardNumber,required this.expiryDate,required this.cvvNumber,required this.nameOnCard});


  @override
  State<PaymentCardDetails> createState() => _PaymentCardDetailsState();
}

class _PaymentCardDetailsState extends State<PaymentCardDetails> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(cardBorderRadius),
        ),
        child: Stack(
          children: [
            // Container(
            //   clipBehavior: Clip.antiAlias,
            //   decoration: BoxDecoration(
            //     image: DecorationImage(
            //       image: Image.asset('assets/card.png').image,
            //       fit: BoxFit.fitWidth
            //     )
            //   ),
            // ),

            Center(

              child: ListTile(
                title: Text(widget.cardNumber,
                  style: GoogleFonts.ptSans(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(widget.expiryDate,
                      style: GoogleFonts.ptSans(),
                    ),
                    Text(widget.cvvNumber,
                      style: GoogleFonts.ptSans(),
                    ),
                  ],
                ),
              ),
            ),

            Positioned(
              bottom: 20,
              right: 0,
              left: 15,
              child: Text(widget.nameOnCard,
                style: GoogleFonts.ptSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}
