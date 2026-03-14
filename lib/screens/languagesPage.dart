import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class LearnLanguagesPage extends StatefulWidget {
  const LearnLanguagesPage({super.key});

  @override
  State<LearnLanguagesPage> createState() => _LearnLanguagesPageState();
}

class _LearnLanguagesPageState extends State<LearnLanguagesPage> {


  List<String> languageTitles = [
    'English',
    'French',
    'Spanish',
    'Arabic',
    'Hindi',
    'Mandarin Chinese',
    'German',
    'Japanese',
    'Korean',
    'Italian',
  ];

  List<String> learnLanguagesLink = [
    'https://youtu.be/juKd26qkNAw?si=ue1pBQXs4yawuDlo',
    'https://youtu.be/Sk6YQynZ1h8?si=OZW3j6MGw_9jq7eF',
    'https://youtu.be/t7-nb1wlnyA?si=RZsVKfihwLFnlQUA',
    'https://youtu.be/NapGLT3WFX8?si=ARmGEk4Hao2tfacx',
    'https://youtu.be/1lrz11BbqCA?si=ARIc65VlTe4UE44t',
    'https://youtu.be/McZW0iDsZns?si=CVzZVprz3LkSBSFE',
    'https://youtu.be/xg60VxyK-9I?si=QvhK3iY8ZEseAVZC',
    'https://youtu.be/8YV8KmfBbBM?si=HdD65gye17kWhu_H',
    'https://youtu.be/ZinAK6n6cWU?si=KpjN2pK-w4nYE1s6',
    'https://youtu.be/gR0SYOCZaNY?si=jySblx682AzrYZD1',
  ];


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
        title: Text('Learn Languages',
          style: GoogleFonts.ptSans(

          ),
        ),
      ),
      body: ListView.separated(
        itemBuilder: (BuildContext context, int index) { 
          return ListTile(
            title: Text(languageTitles[index],
              style: GoogleFonts.ptSans(
                fontSize: 16,
                fontWeight: FontWeight.w600
              ),
            ),
            trailing: IconButton(
              icon:Icon(Icons.link),
              onPressed: () {
                _launchYoutubeVideo(learnLanguagesLink[index]);
              },
            ),
          );
        }, 
        separatorBuilder: (BuildContext context, int index) { 
          return Divider(
            endIndent: 10,
            indent: 10,
          );
        }, 
        itemCount: languageTitles.length,
        
      ),
    );
  }

  Future<void> _launchYoutubeVideo(String youtubeUrl) async {
    final Uri url = Uri.parse(youtubeUrl);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication); //Or LaunchMode.inAppWebView, or LaunchMode.platformDefault
    } else {
      throw 'Could not launch $youtubeUrl';
    }
  }
}
