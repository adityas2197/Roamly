import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'package:roamly/Widgets/customTextFormField.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/custom_classes/custom_providers.dart';
import 'package:roamly/custom_classes/user.dart';
import 'package:roamly/navscreen.dart';
import 'package:roamly/pickImage.dart';


class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController cnfPassController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController birthDateController = TextEditingController();

  ImagePickerService imagePickerService = ImagePickerService();

  DateTime? selectedDate;

  CreateAccountProvider authProvider = CreateAccountProvider();


  @override
  void initState() {
    super.initState();




  }


  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        birthDateController.text = DateFormat('dd-MM-yyyy').format(selectedDate!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      appBar: AppBar(
        backgroundColor: Colors.green,
        leading: IconButton(
          onPressed: (){
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
        centerTitle: true,
        title: Text('Create new account',
          style: GoogleFonts.ptSans(
              fontSize: 22,
              fontWeight: FontWeight.w700
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
        
              Container(
                height: 120,
                width: 120,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Center(
                      child: CircleAvatar(
                        radius: 55,
                        backgroundImage: imagePickerService.image == null ? Image.asset('assets/dummy_profile.jpg').image : FileImage(File(imagePickerService.image!.path)),
                      ),
                    ),
        
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: IconButton.filledTonal(
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                        ),
                        color: Colors.black,
                        onPressed: (){
                          customBottomSheet();
                        },
                        icon: Icon(CupertinoIcons.pencil),
                      ),
                    )
                  ],
                ),
              ),
        
        
              Expanded(
                flex: 2,
                  child: Padding(
                    padding: EdgeInsets.only(top: 28.0),
                    child: Card(
                      margin: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(cardBorderRadius),
                          topRight: Radius.circular(cardBorderRadius),
                        )
                      ),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            CustomTextFormField(
                              controller: nameController,
                              hintText: 'Enter Your Name',
                              inputType: TextInputType.text,
                              isEnabled: true,
                            ),
                            CustomTextFormField(
                              controller: emailController,
                              hintText: 'Enter Your Email ID',
                              inputType: TextInputType.emailAddress,
                              isEnabled: true,
                            ),
        
                            TextFormField(
                              controller: birthDateController,
                              decoration: InputDecoration(
                                hintText: 'Date of Birth',
                                suffixIcon: Icon(Icons.calendar_today),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(cardBorderRadius)
                                ), // Optional: Add an outline border
                              ),
                              readOnly: true,
                              onTap: () => selectDate(context),
        
                            ),
        
                            CustomTextFormField(
                              controller: passController,
                              hintText: 'Enter Password',
                              inputType: TextInputType.visiblePassword,
                              isEnabled: true,
                            ),
                            CustomTextFormField(
                              controller: cnfPassController,
                              hintText: 'Confirm Password',
                              inputType: TextInputType.visiblePassword,
                              isEnabled: true,
                            ),
                            CustomTextFormField(
                              controller: phoneNumberController,
                              hintText: 'Enter Phone Number',
                              inputType: TextInputType.number,
                              isEnabled: true,
                            ),
        
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green
                              ),
                              onPressed: (){
        
                                if(imagePickerService.image == null || nameController.text.isEmpty || emailController.text.isEmpty || passController.text.isEmpty || cnfPassController.text.isEmpty || phoneNumberController.text.isEmpty){
                                  customAlert(
                                    AlertType.error,
                                    'Missing data',
                                    'Please enter all the fields',
                                        () {
                                      Navigator.pop(context);
                                    },
                                  );
                                }
                                else {
                                  // UserClass newUser = UserClass(
                                  //   imageUrl: imagePickerService.image?.path,
                                  //   name: nameController.text,
                                  //   email: emailController.text,
                                  //   dateOfBirth: selectedDate,
                                  //   password: passController.text,
                                  //   phoneNumber: phoneNumberController.text,
                                  // );
                                  //
                                  // Provider.of<UserDataProvider>(
                                  //     context, listen: false).updateUser(newUser);


                                  authProvider.createUserWithEmailAndPassword(
                                      name: nameController.text,
                                      email: emailController.text,
                                      password: passController.text,
                                      birthdate: selectedDate!,
                                      profileImage: imagePickerService.image,
                                  );



                                  customAlert(AlertType.success, 'Success', 'Account created successfully', () {
                                      Navigator.push(context, MaterialPageRoute(
                                          builder: (context) => NavScreen()));
                                    });
        
        
                                }
                              },
                              child: Text('Sign Up',
                                style: GoogleFonts.ptSans(
                                  color: Colors.white
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ))
            ],
          ),
        ),
      ),
    );
  }


  customBottomSheet(){
    showModalBottomSheet<void>(
        context: context,
        isDismissible: false,
        builder: (BuildContext context)
        {
          return Container(
            height: 230,
            padding: EdgeInsets.all(10),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[

                  Container(
                    height: 5,
                    width: 50,
                    decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(cardBorderRadius)
                    ),
                  ),

                  GestureDetector(
                    onTap: (){
                      imagePickerService.clickImageFromGallery().then((value) => setState(() {
                        Navigator.pop(context);
                      }));
                    },
                    child: ListTile(
                      leading: Icon(CupertinoIcons.camera),
                      title: Text('Capture now',
                        style: GoogleFonts.ptSans(),
                      ),
                    ),
                  ),
                  Divider(
                    indent: 10,
                    endIndent: 10,
                  ),
                  GestureDetector(
                    onTap: (){
                      imagePickerService.pickImageFromGallery().then((value) => setState(() {
                        Navigator.pop(context);
                      }));
                    },
                    child: ListTile(
                      leading: Icon(Icons.image_outlined),
                      title: Text('Gallery',
                        style: GoogleFonts.ptSans(),
                      ),
                    ),
                  ),
                  Divider(
                    indent: 10,
                    endIndent: 10,
                  ),
                  GestureDetector(
                    onTap: (){
                      Navigator.pop(context);
                    },
                    child: ListTile(
                      leading: Icon(Icons.close),
                      title: Text('Cancel',
                        style: GoogleFonts.ptSans(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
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

}
