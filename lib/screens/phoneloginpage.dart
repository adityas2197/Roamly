import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roamly/Widgets/customTextFormField.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/screens/otpverifypage.dart';

class PhoneLoginPage extends StatefulWidget {
  const PhoneLoginPage({super.key});

  @override
  State<PhoneLoginPage> createState() => _PhoneLoginPageState();
}

class _PhoneLoginPageState extends State<PhoneLoginPage> {

  String countryCode = '+44';

  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController countryCodeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Center(

                // color: Colors.blue,
                child: CircleAvatar(
                  radius: 55,
                  child: Text('W'),
                ),
              ),
            ),

            Expanded(
              child: Card(
                color: Colors.white,
                margin: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(cardBorderRadius),
                    topRight: Radius.circular(cardBorderRadius),
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text('Login using phone number',
                        textAlign: TextAlign.center,
                        style: pageTitleTextStyle,
                      ),
                      Text('Please enter your country code and phone number',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.ptSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w500

                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 60,
                            child: CustomTextFormField(
                              controller: countryCodeController,
                              hintText: countryCode,
                              inputType: TextInputType.none,
                              isEnabled: false,
                            ),
                          ),
                          SizedBox(width: 10,),
                          Expanded(
                            child: CustomTextFormField(
                              controller: phoneNumberController,
                              hintText: 'Phone Number',
                              inputType: TextInputType.number,
                              isEnabled: true,
                            ),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=> OtpVerifyPage(phoneNumber: phoneNumberController.text,)));
                        },
                        child: Text('Send OTP',
                          style: GoogleFonts.ptSans(
                            color: Colors.white
                          ),
                        ),
                      ),

                      Row(
                        children: [
                          Expanded(child: Divider(
                            endIndent: 10,
                          )),
                          Text('Or',
                            style: GoogleFonts.ptSans(),
                          ),
                          Expanded(child: Divider(
                            indent: 10,
                          )),
                        ],
                      ),

                      TextButton(onPressed: (){}, child: Text('Or using Social Media'))

                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
