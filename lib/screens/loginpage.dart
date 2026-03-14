import 'package:firebase_auth/firebase_auth.dart' hide AuthProvider;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'package:roamly/Widgets/customTextFormField.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/custom_providers.dart';
import 'package:roamly/custom_classes/user.dart';
import 'package:roamly/navscreen.dart';
import 'package:roamly/screens/createaccontpage.dart';
import 'package:roamly/screens/forgotpasswordpage.dart';
import 'package:roamly/screens/phoneloginpage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  TextEditingController loginUsername = TextEditingController();
  TextEditingController loginPassword = TextEditingController();
  Future<void> handleGoogleSignIn() async {

    setState(() {
      isGoogleSigningIn = true;
    });

    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      if (googleUser != null) {
        final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
        final OAuthCredential credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );



        await FirebaseAuth.instance.signInWithCredential(credential);

        UserClass newGoogleUser = UserClass(
          imageUrl: googleUser.photoUrl,
          name: googleUser.displayName,
          email: googleUser.email,
          dateOfBirth: null,
          password: null,
        );

        Provider.of<UserDataProvider>(context, listen: false).updateUser(newGoogleUser);


        Navigator.push(context, MaterialPageRoute(builder: (context)=> NavScreen()));
        // Handle successful sign-in

      } else {
        print('Google sign-in canceled.');
        // Handle sign-in cancellation

      }
    } catch (error) {
      print('Error signing in: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error signing in. Please try again.')),
      );
    } finally {
      setState(() {
        isGoogleSigningIn = false;
      });
    }
  }

  // Future<void> handleFacebookSignIn() async {
  //   setState(() {
  //     isFacebookSigningIn = true;
  //   });
  //
  //   try {
  //     final LoginResult result = await FacebookAuth.instance.login();
  //
  //     if (result.status == LoginStatus.success) {
  //       final userData = await FacebookAuth.instance.getUserData();
  //       print(userData); // Access user data here
  //       // Handle successful sign-in
  //     } else {
  //       print(result.status);
  //       print(result.message);
  //       // Handle sign-in failure
  //     }
  //   } catch (error) {
  //     print('Error signing in: $error');
  //     // Handle error
  //   } finally {
  //     setState(() {
  //       isFacebookSigningIn = false;
  //     });
  //   }
  // }

  @override
  void initState() {
    super.initState();

    requestPermissions();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              Container(
                height: 350,
                child: CircleAvatar(
                  radius: 65,
                  child: Text('Roamly',
                    style: GoogleFonts.ptSans(
                      fontSize: 20,
                      fontWeight: FontWeight.w700
                    ),
                  ),
                  // foregroundImage: Image.asset('assets/app_logo.png',
                  //   height: 10,
                  //   width: 10,
                  // ).image,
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
                          child: Text('LOGIN',
                            style: GoogleFonts.ptSans(
                              fontSize: 40,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),


                        CustomTextFormField(
                          controller: loginUsername,
                          hintText: 'Enter Username',
                          inputType: TextInputType.emailAddress,
                          isEnabled: true,
                        ),
                        CustomTextFormField(
                          controller: loginPassword,
                          hintText: 'Enter Password',
                          inputType: TextInputType.visiblePassword,
                          isEnabled: true,
                        ),

                        TextButton(
                          onPressed: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=> ForgotPasswordPage()));
                          },
                          child: Text('Forgot Password ?',
                            style: GoogleFonts.ptSans(
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.blue
                            ),
                          ),
                        ),

                        ElevatedButton(
                          onPressed: ()async{

                            if(loginUsername.text.isEmpty || loginPassword.text.isEmpty){
                              customAlert(
                                AlertType.error,
                                'Missing data',
                                'Please enter valid credentials',
                                    () {
                                  Navigator.pop(context);
                                },
                              );
                            }
                            else {

                              await Provider.of<AuthProvider>(context, listen: false).login();
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (context) => NavScreen()),
                              );


                            }
                          },

                          child: Text('Login'),
                        ),

                        Row(
                          children: [
                            Expanded(child: Divider(
                              endIndent: 10,
                            )),
                            Text('Or login with',
                              style: GoogleFonts.ptSans(),
                            ),
                            Expanded(child: Divider(
                              indent: 10,
                            )),
                          ],
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                shape: CircleBorder(),
                              ),
                              onPressed: (){
                                handleGoogleSignIn();
                              },
                              child: Image.asset('assets/google_icon.png',
                                height: 30,
                                width: 30,
                              ),
                            ),

                            SizedBox(
                              width: 40,
                            ),

                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                shape: CircleBorder(),

                              ),
                              onPressed: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=> PhoneLoginPage()));
                              },
                              child: Image.asset('assets/phone_icon.png',
                                height: 25,
                                width: 25,
                              ),
                            ),
                            // SizedBox(
                            //   width: 40,
                            // ),

                            // ElevatedButton(
                            //   style: ElevatedButton.styleFrom(
                            //     shape: CircleBorder(),
                            //
                            //   ),
                            //   onPressed: (){
                            //     handleFacebookSignIn();
                            //   },
                            //   child: Image.asset('assets/facebook_icon.png',
                            //     height: 30,
                            //     width: 30,
                            //   ),
                            // ),

                          ],
                        ),


                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: GoogleFonts.ptSans(
                              color: Colors.black,
                              fontSize: 18
                            ),
                            children: [
                              TextSpan(
                                text: "Don't have an account? "
                              ),
                              TextSpan(
                                text: "Sign up",
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=> CreateAccountPage()));
                                  },
                                style: TextStyle(
                                  color: Colors.blue,
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colors.blue,
                                )
                              )
                            ]
                          ),
                        ),


                      ],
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

  customAlert(AlertType alertType,String alertTitle,String alertDesc,Function() onTap){
    Alert(
      context: context,
      type: alertType,
      title:alertTitle,
      desc: alertDesc,

      buttons: [
        DialogButton(
          child: Text(
            "Okay!",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          onPressed: onTap,
          width: 120,
        )
      ],
    ).show();
  }

  requestPermissions()async{

    if(await Permission.location.isDenied || await Permission.location.isPermanentlyDenied || await Permission.notification.isDenied){
      Permission.location.request();
      Permission.notification.request();
    }
    else{

    }
  }
}
