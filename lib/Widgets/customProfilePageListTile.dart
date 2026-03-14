import 'package:flutter/material.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/screens/languagesPage.dart';
import 'package:roamly/screens/loginpage.dart';
import 'package:roamly/screens/paymentsMethods.dart';

class CustomProfilePageListTile extends StatefulWidget {

  int index;

  CustomProfilePageListTile({super.key,required this.index});

  @override
  State<CustomProfilePageListTile> createState() => _CustomProfilePageListTileState();
}

class _CustomProfilePageListTileState extends State<CustomProfilePageListTile> {

  List<Widget> widgetList = [
    PaymentsMethodsPage(),
    Container(),
    Container(),
    Container(),
    LearnLanguagesPage(),
    Container(),
    Container(),
    LoginPage(),
  ];



  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> widgetList[widget.index]));
      },
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: CircleAvatar(child: Icon(profilePageIcons[widget.index])),
        title: Text(profilePageTitles[widget.index]),
        subtitle: widget.index > 3 ? SizedBox.shrink() : Text(profilePageSubTitles[widget.index]),
        trailing: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios)),
      ),
    );
  }
}
