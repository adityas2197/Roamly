import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roamly/Widgets/customTextFormField.dart';
import 'package:roamly/Widgets/paymentMethodTile.dart';
import 'package:roamly/constants.dart';

class PaymentsMethodsPage extends StatefulWidget {
  const PaymentsMethodsPage({super.key});

  @override
  State<PaymentsMethodsPage> createState() => _PaymentsMethodsPageState();
}

class _PaymentsMethodsPageState extends State<PaymentsMethodsPage> {

  TextEditingController cardNumberController = TextEditingController();
  TextEditingController expiryDateController = TextEditingController();
  TextEditingController cvvController = TextEditingController();
  TextEditingController nameOnCardController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: (){
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text('Add Cards',
          style: GoogleFonts.ptSans(

          ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Container(
              height: 350,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CustomTextFormField(
                    controller: cardNumberController,
                    hintText: '**** **** **** 1234',
                    inputType: TextInputType.number,
                    isEnabled: true,
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: CustomTextFormField(
                          controller: expiryDateController,
                          hintText: 'MM/YYYY',
                          inputType: TextInputType.datetime,
                          isEnabled: true,
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: CustomTextFormField(
                          controller: cvvController,
                          hintText: 'cvv',
                          inputType: TextInputType.number,
                          isEnabled: true,
                        ),
                      ),
                    ],
                  ),
                  CustomTextFormField(
                    controller: nameOnCardController,
                    hintText: 'Name As on Card',
                    inputType: TextInputType.number,
                    isEnabled: true,
                  ),

                  Container(
                    height: 60,
                    child: ElevatedButton(
                      onPressed: (){},
                      child: Text('Save',
                        style: GoogleFonts.ptSans(
                          fontSize: 18
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: 3,
                itemBuilder: (BuildContext context, int index) {
                  return PaymentCardDetails(
                    cardNumber: '0000 0000 0000 1234',
                    expiryDate: 'mm/yyyy',
                    cvvNumber: '***',
                    nameOnCard: 'aditya shelar',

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
