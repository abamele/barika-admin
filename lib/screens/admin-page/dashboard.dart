import 'dart:async';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_analog_clock/flutter_analog_clock.dart';

import '../../widgets/dashboard-widget/card-tile-widget.dart';
import '../../widgets/dashboard-widget/project-widget.dart';
import '../../widgets/dashboard-widget/quick-contact-widget.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  static const String routeName = "\DashboardPage";

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  double minutesAngle = 0;
  double secondsAngle = 0;
  double hoursAngle = 0;
  late Timer timer;
  TimeOfDay timeOfDay = TimeOfDay.now();

 /* @override
  void initState() {
    timer = Timer.periodic(Duration(microseconds: 500), (timer) {
      final now = DateTime.now();
      setState(() {
        secondsAngle = (pi / 30) * now.second;
        minutesAngle = (pi / 30) * now.minute;
        hoursAngle = (pi / 6 * now.hour) + (pi / 45 * minutesAngle);
      });
    });

    timer = Timer.periodic(Duration(microseconds: 500), (timer) {
      if (timeOfDay.minute != TimeOfDay.now().minute) {
        setState(() {
          timeOfDay = TimeOfDay.now();
        });
      }
    });
    super.initState();
  }*/

  @override
  Widget build(BuildContext context) {
    final _media = MediaQuery.of(context).size;

    String _period = timeOfDay.period == DayPeriod.am ? "AM" : "PM";

    print(_media);
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth <= 550) {
          return Material(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                /*RespWidget.isLargeScreen(context)
                    ? SideBarMenu()
                    : Container(),*/
                Flexible(
                  fit: FlexFit.loose,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      Expanded(
                        child: ListView(
                          padding: EdgeInsets.only(
                              top: 20, left: 20, right: 20, bottom: 20),
                          children: <Widget>[
                            IntrinsicHeight(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Column(
                                    children: <Widget>[
                                      IntrinsicHeight(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: <Widget>[
                                            CardTile(
                                              iconBgColor: Colors.orange,
                                              cardTitle: 'Categories',
                                              icon: Icons.dashboard,
                                              subText: 'Today',
                                              mainText: '230',
                                            ),
                                            SizedBox(width: 20),
                                            CardTile(
                                              iconBgColor: Colors.pinkAccent,
                                              cardTitle: 'Products',
                                              icon: Icons.shop,
                                              subText: 'Today',
                                              mainText: '3.560',
                                            ),
                                            SizedBox(width: 20),
                                            CardTile(
                                              iconBgColor: Colors.green,
                                              cardTitle: 'Orders',
                                              icon: CupertinoIcons.cart,
                                              subText: 'Today',
                                              mainText: '2500',
                                            ),
                                            SizedBox(width: 20),
                                            CardTile(
                                              iconBgColor:
                                                  Colors.lightBlueAccent,
                                              cardTitle: 'Buyers',
                                              icon: CupertinoIcons.person_3,
                                              subText: 'Today',
                                              mainText: '112',
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      IntrinsicHeight(
                                        child: Row(
                                          children: <Widget>[
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Material(
                                                  elevation: 8,
                                                  borderRadius:
                                                  BorderRadius.circular(4),
                                                  shadowColor: Colors.grey,
                                                  color: Color(0xFF7560ED),
                                                  child: Stack(
                                                    children: <Widget>[
                                                      Container(
                                                        padding: _media.width >=
                                                            1280
                                                            ? EdgeInsets.all(15)
                                                            : EdgeInsets.all(5),
                                                        decoration:
                                                        BoxDecoration(
                                                          borderRadius:
                                                          BorderRadius
                                                              .circular(4),
                                                          color:
                                                          Color(0xFF7560ED),
                                                        ),
                                                        height:
                                                        _media.height / 3.1,
                                                        width: _media.width / 4,
                                                        child: Column(
                                                          mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                          crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                          children: <Widget>[
                                                            Container(
                                                              height: 180,
                                                              width: 180,
                                                              child:
                                                              AnalogClock(),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                SizedBox(height: 15),
                                                Material(
                                                  elevation: 8,
                                                  borderRadius:
                                                      BorderRadius.circular(4),
                                                  shadowColor: Colors.grey,
                                                  color: Color(0xFF25C6DA),
                                                  child: Stack(
                                                    children: <Widget>[
                                                      Container(
                                                        padding: _media.width >=
                                                                1280
                                                            ? EdgeInsets.all(15)
                                                            : EdgeInsets.all(5),
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(4),
                                                          color:
                                                              Color(0xFF25C6DA),
                                                        ),
                                                        height:
                                                            _media.height / 3.1,
                                                        width: _media.width / 4,
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: <Widget>[
                                                            SizedBox(width: 20),
                                                            Center(
                                                              child: Text(
                                                                "Welcome to Barika Admin Panel",
                                                                softWrap: true,
                                                                style:
                                                                    TextStyle(
                                                                  fontSize: 18,
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                              ),
                                                            ),

                                                            /*Spacer(),
                                                            Flexible(
                                                              child: Text(
                                                                  "35487",
                                                                  style: TextStyle(
                                                                    fontSize: 24,
                                                                    color: Colors.white,
                                                                  ),
                                                                  overflow:TextOverflow.ellipsis
                                                              ),
                                                            ),
                                                            SizedBox(height: 20),*/
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                /*SizedBox(
                                                  height: 15,
                                                ),
                                                ChartCardTile(
                                                  cardColor: Color(0xFF25C6DA),
                                                  cardTitle: 'Download count',
                                                  subText: 'March 2017',
                                                  icon: Icons.cloud_upload,
                                                  typeText: '35487',
                                                ),*/
                                              ],
                                            ),
                                            SizedBox(
                                              width: 20,
                                            ),
                                            ProjectWidget(media: _media),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Material(
                                    elevation: 10,
                                    shadowColor: Colors.grey,
                                    //borderRadius: BorderRadius.circular(4),
                                    child: Container(
                                      padding: EdgeInsets.only(
                                          top: 10, left: 10, right: 10),
                                      height: _media.height / 1.17,
                                      width: _media.width / 5.3 - 12,
                                      color: Colors.white,
                                      child: RotatedBox(
                                        quarterTurns: 3,
                                        child: Image(
                                          image: AssetImage(
                                            "assets/logo.jpg",
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            /*IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: <Widget>[
                                  CommentWidget(media: _media),
                                  SizedBox(
                                    width: 20,
                                  ),
                                  ProfileWidget(media: _media),
                                ],
                              ),
                            ),
                            SizedBox(height: 20),*/
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        } else if (constraints.maxWidth <= 1100 &&
            constraints.maxWidth >= 550) {
          return Center(
              child: Material(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                /*RespWidget.isLargeScreen(context)
                    ? SideBarMenu()
                    : Container(),*/
                Flexible(
                  fit: FlexFit.loose,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      Expanded(
                        child: ListView(
                          padding: EdgeInsets.only(
                              top: 20, left: 20, right: 20, bottom: 20),
                          children: <Widget>[
                            IntrinsicHeight(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Column(
                                    children: <Widget>[
                                      IntrinsicHeight(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: <Widget>[
                                            CardTile(
                                              iconBgColor: Colors.orange,
                                              cardTitle: 'Categories',
                                              icon: Icons.dashboard,
                                              subText: 'Today',
                                              mainText: '230',
                                            ),
                                            SizedBox(width: 20),
                                            CardTile(
                                              iconBgColor: Colors.pinkAccent,
                                              cardTitle: 'Products',
                                              icon: Icons.shop,
                                              subText: 'Today',
                                              mainText: '3.560',
                                            ),
                                            SizedBox(width: 20),
                                            CardTile(
                                              iconBgColor: Colors.green,
                                              cardTitle: 'Orders',
                                              icon: CupertinoIcons.cart,
                                              subText: 'Today',
                                              mainText: '2500',
                                            ),
                                            SizedBox(width: 20),
                                            CardTile(
                                              iconBgColor:
                                                  Colors.lightBlueAccent,
                                              cardTitle: 'Buyers',
                                              icon: CupertinoIcons.person_3,
                                              subText: 'Today',
                                              mainText: '112',
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      IntrinsicHeight(
                                        child: Row(
                                          children: <Widget>[
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: <Widget>[
                                                Material(
                                                  elevation: 8,
                                                  borderRadius:
                                                  BorderRadius.circular(4),
                                                  shadowColor: Colors.grey,
                                                  color: Color(0xFF7560ED),
                                                  child: Stack(
                                                    children: <Widget>[
                                                      Container(
                                                        padding: _media.width >=
                                                            1280
                                                            ? EdgeInsets.all(15)
                                                            : EdgeInsets.all(5),
                                                        decoration:
                                                        BoxDecoration(
                                                          borderRadius:
                                                          BorderRadius
                                                              .circular(4),
                                                          color:
                                                          Color(0xFF7560ED),
                                                        ),
                                                        height:
                                                        _media.height / 3.1,
                                                        width: _media.width / 4,
                                                        child: Column(
                                                          mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                          crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                          children: <Widget>[
                                                            Container(
                                                              height: _media.height * 0.2,
                                                              width: _media.width * 0.2,
                                                              child:
                                                              AnalogClock(),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                SizedBox(height: 15),
                                                Material(
                                                  elevation: 8,
                                                  borderRadius:
                                                  BorderRadius.circular(4),
                                                  shadowColor: Colors.grey,
                                                  color: Color(0xFF25C6DA),
                                                  child: Stack(
                                                    children: <Widget>[
                                                      Container(
                                                        padding: _media.width >=
                                                            1280
                                                            ? EdgeInsets.all(15)
                                                            : EdgeInsets.all(5),
                                                        decoration:
                                                        BoxDecoration(
                                                          borderRadius:
                                                          BorderRadius
                                                              .circular(4),
                                                          color:
                                                          Color(0xFF25C6DA),
                                                        ),
                                                        height:
                                                        _media.height / 3.1,
                                                        width: _media.width / 4,
                                                        child: Column(
                                                          mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                          crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                          children: <Widget>[
                                                            SizedBox(width: 20),
                                                            Center(
                                                              child: Text(
                                                                "Welcome to Barika Admin Panel",
                                                                softWrap: true,
                                                                style:
                                                                TextStyle(
                                                                  fontSize: 18,
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                              ),
                                                            ),

                                                            /*Spacer(),
                                                            Flexible(
                                                              child: Text(
                                                                  "35487",
                                                                  style: TextStyle(
                                                                    fontSize: 24,
                                                                    color: Colors.white,
                                                                  ),
                                                                  overflow:TextOverflow.ellipsis
                                                              ),
                                                            ),
                                                            SizedBox(height: 20),*/
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              width: 20,
                                            ),
                                            ProjectWidget(media: _media),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Material(
                                    elevation: 10,
                                    shadowColor: Colors.grey,
                                    //borderRadius: BorderRadius.circular(4),
                                    child: Container(
                                        padding: EdgeInsets.only(top: 10, left: 10, right: 10),
                                        height: _media.height / 1.17 ,
                                        width: _media.width*0.1,
                                        color: Colors.white,
                                        child: RotatedBox(
                                          quarterTurns: 3,
                                          child: Image(
                                            image: AssetImage("assets/logo.jpg", ),
                                            fit: BoxFit.fill,
                                          ),
                                        )
                                    ),
                                  )
                                ],
                              ),
                            ),
                            /*IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: <Widget>[
                                  CommentWidget(media: _media),
                                  SizedBox(
                                    width: 20,
                                  ),
                                  ProfileWidget(media: _media),
                                ],
                              ),
                            ),
                            SizedBox(height: 20),*/
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ));
        } else if (constraints.maxWidth >= 1100) {
          return Material(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                /*RespWidget.isLargeScreen(context)
                    ? SideBarMenu()
                    : Container(),*/
                Flexible(
                  fit: FlexFit.loose,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      Expanded(
                        child: ListView(
                          padding: EdgeInsets.only(
                              top: 20, left: 20, right: 20, bottom: 20),
                          children: <Widget>[
                            IntrinsicHeight(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Column(
                                    children: <Widget>[
                                      IntrinsicHeight(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: <Widget>[
                                            CardTile(
                                              iconBgColor: Colors.orange,
                                              cardTitle: 'Categories',
                                              icon: Icons.dashboard,
                                              subText: 'Today',
                                              mainText: '230',
                                            ),
                                            SizedBox(width: 20),
                                            CardTile(
                                              iconBgColor: Colors.pinkAccent,
                                              cardTitle: 'Products',
                                              icon: Icons.shop,
                                              subText: 'Today',
                                              mainText: '3.560',
                                            ),
                                            SizedBox(width: 20),
                                            CardTile(
                                              iconBgColor: Colors.green,
                                              cardTitle: 'Orders',
                                              icon: CupertinoIcons.cart,
                                              subText: 'Today',
                                              mainText: '2500',
                                            ),
                                            SizedBox(width: 20),
                                            CardTile(
                                              iconBgColor:
                                                  Colors.lightBlueAccent,
                                              cardTitle: 'Buyers',
                                              icon: CupertinoIcons.person_3,
                                              subText: 'Today',
                                              mainText: '112',
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      IntrinsicHeight(
                                        child: Row(
                                          children: <Widget>[
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Material(
                                                  elevation: 8,
                                                  borderRadius:
                                                      BorderRadius.circular(4),
                                                  shadowColor: Colors.grey,
                                                  color: Color(0xFF7560ED),
                                                  child: Stack(
                                                    children: <Widget>[
                                                      Container(
                                                        padding: _media.width >=
                                                                1280
                                                            ? EdgeInsets.all(15)
                                                            : EdgeInsets.all(5),
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(4),
                                                          color:
                                                          Color(0xFF7560ED),
                                                        ),
                                                        height:
                                                            _media.height / 3.1,
                                                        width: _media.width / 4,
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: <Widget>[
                                                            SizedBox(width: 20),
                                                            /*Container(
                                                              height: 210,
                                                              width: 210,
                                                              child:
                                                                  AnalogClock(),
                                                            ),*/
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 15,
                                                ),
                                                Material(
                                                  elevation: 8,
                                                  borderRadius:
                                                      BorderRadius.circular(4),
                                                  shadowColor: Colors.grey,
                                                  color: Color(0xFF25C6DA),
                                                  child: Stack(
                                                    children: <Widget>[
                                                      Container(
                                                        padding: _media.width >=
                                                                1280
                                                            ? EdgeInsets.all(15)
                                                            : EdgeInsets.all(5),
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(4),
                                                          color:
                                                          Color(0xFF25C6DA),
                                                        ),
                                                        height:
                                                            _media.height / 3.1,
                                                        width: _media.width / 4,
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: <Widget>[
                                                            SizedBox(width: 20),
                                                            Container(
                                                              child: Text(
                                                                "Welcome to Barika Admin Panel",
                                                                style: TextStyle(
                                                                  color: Colors.white,
                                                                    fontSize:
                                                                        18),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              width: 20,
                                            ),
                                            ProjectWidget(media: _media),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  QuickContact(media: _media)
                                ],
                              ),
                            ),
                            /*IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: <Widget>[
                                  CommentWidget(media: _media),
                                  SizedBox(
                                    width: 20,
                                  ),
                                  ProfileWidget(media: _media),
                                ],
                              ),
                            ),
                            SizedBox(height: 20),*/
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }
        return Container();
      },
    );
  }
}
