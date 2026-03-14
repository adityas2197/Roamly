import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roamly/Widgets/customTextFormField.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/navscreen.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {

  TextEditingController loginUsernameController = TextEditingController();
  TextEditingController verifyUsernameController = TextEditingController();
  TextEditingController changePasswordController = TextEditingController();
  TextEditingController confirmChangePasswordController = TextEditingController();

  bool verifyPassword = false;
  bool isNewPassword = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 50,
            ),

            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: IconButton.filledTonal(
                  onPressed: (){
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back),
                ),
              ),
            ),

            Container(
              height: 300,
              child: CircleAvatar(
                radius: 65,
                child: Text('Roamly',
                  style: GoogleFonts.ptSans(
                      fontSize: 20,
                      fontWeight: FontWeight.w700
                  ),
                ),
              ),
            ),


            Expanded(
              flex: 2,
              child: Card(
                margin: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(cardBorderRadius),
                        topRight: Radius.circular(cardBorderRadius)
                    )
                ),
                child: Container(
                  // color: Colors.red,
                  padding: EdgeInsets.only(top: 15,right: 20,left: 20,bottom: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Center(
                        child: Text('Change Password',
                          style: GoogleFonts.ptSans(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),


                      CustomTextFormField(
                        controller: loginUsernameController,
                        hintText: 'Enter Username',
                        inputType: TextInputType.emailAddress,
                        isEnabled: true,
                      ),
                      CustomTextFormField(
                        controller: verifyUsernameController,
                        hintText: 'Verification Code',
                        inputType: TextInputType.text,
                        isEnabled: verifyPassword,
                      ),

                      isNewPassword
                          ? CustomTextFormField(controller: changePasswordController,
                          hintText: 'New Password',
                          inputType: TextInputType.text,
                          isEnabled: isNewPassword)
                          :SizedBox(),

                      isNewPassword ? CustomTextFormField(controller: confirmChangePasswordController,
                          hintText: 'Confirm New Password',
                          inputType: TextInputType.text,
                          isEnabled: isNewPassword) : SizedBox(),



                      ElevatedButton(
                        onPressed: (){

                          ///after adding username
                          setState(() {
                            verifyPassword = !verifyPassword;
                          });

                          ///after verification
                          setState(() {
                            isNewPassword = !isNewPassword;
                          });

                        },
                        child: Text('Verify'),
                      ),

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
