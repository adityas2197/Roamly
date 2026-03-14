import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roamly/constants.dart';
import 'package:roamly/screens/individualCityPage.dart';


class PlanHomePage extends StatefulWidget {
  const PlanHomePage({super.key});

  @override
  State<PlanHomePage> createState() => _PlanHomePageState();
}

class _PlanHomePageState extends State<PlanHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Plan your trip',
          style: GoogleFonts.ptSans(
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: CircleAvatar(
              radius: 30,
              child: Text('AS'),
            ),
          ),
        ],
      ),
      body: Container(
        // color: Colors.blue,
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ongoing Trips',
                  style: sectionTitleTextStyle,
                ),

                SizedBox(
                  height: 10,
                ),

                GestureDetector(
                  onTap: (){
                    // Navigator.push(context, MaterialPageRoute(builder: (context)=> IndividualCityPage(title: 'Tokyo, Japan')));
                  },
                  child: Container(
                    height: 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(cardBorderRadius),
                        topRight: Radius.circular(cardBorderRadius),
                      ),
                    ),
                    child: Column(
                      children: [
                        Container(
                          height: 180,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(cardBorderRadius),
                              topRight: Radius.circular(cardBorderRadius),
                            ),
                          ),
                          // child: Card(),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text('Tokyo, Japan',
                                style: sectionTitleTextStyle,
                              ),

                              Text('2 days to go',
                                style: cardTitleTextStyle,
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Chip(label: Text('$gBPSign''2000',
                                      style: GoogleFonts.ptSans(
                                          color: Colors.black
                                      ),
                                    )),

                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        elevation: 0,
                                        backgroundColor: Colors.blue
                                      ),
                                      onPressed: (){},
                                      child: Text('Add updates',
                                        style: GoogleFonts.ptSans(
                                          color: Colors.white
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),

              ],
            ),

            SizedBox(
              height: 15,
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Recent Trips',
                    style: sectionTitleTextStyle,
                  ),
              
                  SizedBox(
                    height: 10,
                  ),
              
                  Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      primary: false,
                      itemCount: 3,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (BuildContext context, int index) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: GestureDetector(
                            onTap: (){
                              // Navigator.push(context, MaterialPageRoute(builder: (context)=> IndividualCityPage(title: 'Bali, Thailand')));

                            },
                            child: Container(
                              width: 200,
                              height: 100,

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [

                                  Container(
                                    height: 200,
                                    width: 200,
                                    child: Card(
                                      color: Colors.green,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(cardBorderRadius)
                                      ),
                                      child: Center(child: Text('data')),
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 12),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children: [
                                        Text('Bali, Thailand',
                                          style: sectionTitleTextStyle,
                                        ),

                                        SizedBox(
                                          height: 20,
                                        ),

                                        Text('3 months ago',
                                          style: GoogleFonts.ptSans(),
                                        ),

                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  )
              
                  // Container(
                  //   height: 300,
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.only(
                  //       topLeft: Radius.circular(cardBorderRadius),
                  //       topRight: Radius.circular(cardBorderRadius),
                  //     ),
                  //   ),
                  //   child: Column(
                  //     children: [
                  //       Container(
                  //         height: 180,
                  //         clipBehavior: Clip.antiAlias,
                  //         decoration: BoxDecoration(
                  //           color: Colors.green,
                  //           borderRadius: BorderRadius.only(
                  //             topLeft: Radius.circular(cardBorderRadius),
                  //             topRight: Radius.circular(cardBorderRadius),
                  //           ),
                  //         ),
                  //         // child: Card(),
                  //       ),
                  //       Expanded(
                  //         child: Column(
                  //           crossAxisAlignment: CrossAxisAlignment.start,
                  //           mainAxisAlignment: MainAxisAlignment.spaceAround,
                  //           children: [
                  //             Text('Tokyo, Japan',
                  //               style: sectionTitleTextStyle,
                  //             ),
                  //
                  //             Text('2 days to go',
                  //               style: cardTitleTextStyle,
                  //             ),
                  //
                  //             Padding(
                  //               padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  //               child: Row(
                  //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //                 children: [
                  //                   Chip(label: Text('$gBPSign''2000')),
                  //
                  //                   ElevatedButton(onPressed: (){}, child: Text('Add updates')),
                  //                 ],
                  //               ),
                  //             )
                  //           ],
                  //         ),
                  //       )
                  //     ],
                  //   ),
                  // ),
              
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
