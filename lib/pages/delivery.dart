import 'package:coffee_shop/pages/order.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class Delivery extends StatefulWidget {
  const Delivery({super.key});

  @override
  State<Delivery> createState() => _DeliveryState();
}

class _DeliveryState extends State<Delivery> {
  final TransformationController _controller = TransformationController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_){
      final screenHeight = MediaQuery.of(context).size.height;
      final screenWidth = MediaQuery.of(context).size.width;

      _controller.value = Matrix4.identity()
      ..translate(-screenHeight / 3);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withOpacity(0.98),
      body: Stack(
        children: [
          InteractiveViewer(
            transformationController: _controller,
            panEnabled: true,
          scaleEnabled: true,
          minScale: 1,
          maxScale: 4,
          constrained: false,
          child: Stack(
            children: [
              Image.asset(
              "assets/images/delivery/Maps.png",
              //fit: BoxFit.cover,
            ),
              Positioned(
                left: 398,
                  top: 208,
                  child: SvgPicture.asset(
                    "assets/icons/delivery/DeliveryL.svg",
                    height: 28,
                    width: 28,
                  )
              ),
              Positioned(
                  left: 410,
                  top: 165,
                  child: SvgPicture.asset(
                    "assets/icons/delivery/Rute.svg",
                    height: 150,
                    width: 140,
                  )
              ),
              Positioned(
                  left: 564,
                  top: 308,
                  child: SizedBox(
                    height: 44,
                    width: 44,
                    child: ElevatedButton(
                        onPressed: () {
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: Colors.white,
                              barrierColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                              ),
                              builder: (context) {
                                return FractionallySizedBox(
                                  heightFactor: 0.4,
                                  widthFactor: 1,
                                  child: Container(
                                    padding: EdgeInsets.only(left: 26, right: 26),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 5, 
                                          width: MediaQuery.of(context).size.width / 8,
                                          margin: EdgeInsets.only(top: 19, bottom: 21),
                                          decoration: BoxDecoration(
                                            color: Color(0XFFE3E3E3),
                                            borderRadius: BorderRadius.circular(19),
                                          ),
                                        ),
                                        //SizedBox(height: 16,),
                                        Text(
                                          "10 minutes left",
                                          style: GoogleFonts.sora(
                                              textStyle: TextStyle(
                                                color: Color(0XFF242424),
                                                fontSize: 19,
                                                fontWeight: FontWeight.w600,
                                              )
                                          ),
                                        ),
                                        SizedBox(height: 5,),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              "Delivery to",
                                              style: GoogleFonts.sora(
                                                textStyle: TextStyle(
                                                  color: Color(0XFF808080),
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: 4,),
                                            Text(
                                              "Jl. Kpg Sutoyo",
                                              style: GoogleFonts.sora(
                                                textStyle: TextStyle(
                                                  color: Color(0XFF2A2A2A),
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 35,),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              height: 4,
                                              width: MediaQuery.of(context).size.width / 5,
                                              decoration: BoxDecoration(
                                                color: Color(0XFF36C07E),
                                                borderRadius: BorderRadius.circular(23),
                                              ),
                                            ),
                                            Container(
                                              height: 4,
                                              width: MediaQuery.of(context).size.width / 5,
                                              decoration: BoxDecoration(
                                                color: Color(0XFF36C07E),
                                                borderRadius: BorderRadius.circular(23),
                                              ),
                                            ),
                                            Container(
                                              height: 4,
                                              width: MediaQuery.of(context).size.width / 5,
                                              decoration: BoxDecoration(
                                                color: Color(0XFF36C07E),
                                                borderRadius: BorderRadius.circular(23),
                                              ),
                                            ),
                                            Container(
                                              height: 4,
                                              width: MediaQuery.of(context).size.width / 5,
                                              decoration: BoxDecoration(
                                                color: Color(0XFFE3E3E3),
                                                borderRadius: BorderRadius.circular(23),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 21,),
                                        Container(
                                          height: MediaQuery.of(context).size.height / 10,
                                          width: double.infinity, 
                                          decoration: BoxDecoration(
                                            color: Color(0XFFFFFFFF), 
                                            borderRadius: BorderRadius.circular(15),
                                            border: Border.all(
                                              color: Color(0XFFE3E3E3),
                                            )
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(13),
                                            child: Row(
                                              children: [
                                                Container(
                                                  height: MediaQuery.of(context).size.height / 15,
                                                  width: MediaQuery.of(context).size.width / 7,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius: BorderRadius.circular(16),
                                                    border: Border.all(
                                                      color: Color(0XFFE3E3E3),
                                                    )
                                                  ),
                                                  child: Center(
                                                    child: Container(
                                                      height: MediaQuery.of(context).size.height / 28,
                                                      width: MediaQuery.of(context).size.width / 13,
                                                      decoration: BoxDecoration(
                                                        color: Colors.transparent,
                                                      ),
                                                      child: Image.asset(
                                                        "assets/images/delivery/DeliveryB.png",
                                                        fit: BoxFit.cover,
                                                      )
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 13,),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        "Delivered your order",
                                                        style: GoogleFonts.sora(
                                                          textStyle: TextStyle(
                                                            color: Color(0XFF242424),
                                                            fontSize: 17,
                                                            fontWeight: FontWeight.w600,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(height: 5,),
                                                      Text(
                                                        "We will deliver your goods to you in the shortes possible time.",
                                                        style: GoogleFonts.sora(
                                                          textStyle: TextStyle(
                                                            color: Color(0XFFA2A2A2),
                                                            fontSize: 15,
                                                            fontWeight: FontWeight.w400,
                                                          )
                                                        ),
                                                        overflow: TextOverflow.ellipsis,
                                                        maxLines: 2,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 15,),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  height: MediaQuery.of(context).size.height / 15.1, 
                                                  width: MediaQuery.of(context).size.width / 7, 
                                                  decoration: BoxDecoration(
                                                    color: Colors.transparent, 
                                                    borderRadius: BorderRadius.circular(17),
                                                  ),
                                                  child: Image.asset(
                                                    "assets/images/delivery/Profile.png",
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                                SizedBox(width: 19,),
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "Brooklyn Simmons",
                                                      style: GoogleFonts.sora(
                                                        textStyle: TextStyle(
                                                          color: Color(0XFF242424),
                                                          fontSize: 17,
                                                          fontWeight: FontWeight.w600,
                                                        )
                                                      ),
                                                    ),
                                                    SizedBox(height: 5,),
                                                    Text(
                                                      "Personal Courier", 
                                                      style: GoogleFonts.sora(
                                                        textStyle: TextStyle(
                                                          color: Color(0XFFA2A2A2),
                                                          fontSize: 15,
                                                          fontWeight: FontWeight.w400,
                                                        )
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ), 
                                            Container(
                                              height: MediaQuery.of(context).size.height / 19,
                                              width: MediaQuery.of(context).size.width / 8.5,
                                              decoration: BoxDecoration(
                                                color: Colors.transparent, 
                                                borderRadius: BorderRadius.circular(15),
                                                border: Border.all(
                                                  color: Color(0XFFE3E3E3),
                                                )
                                              ),
                                              child: Center(
                                                child: SvgPicture.asset(
                                                  "assets/icons/delivery/Icon.svg",
                                                  height: MediaQuery.of(context).size.height / 40,
                                                  width: MediaQuery.of(context).size.width / 40,

                                                ),
                                              ),
                                            )
                                          ],
                                        ), 
                                      ],
                                    ),
                                  ),
                                );
                              }
                          );
                        },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0XFFFFFFFF),
                        padding: EdgeInsets.zero,
                        elevation: 2,
                        shape: CircleBorder(),
                      ),
                        child: Image.asset(
                          "assets/images/delivery/Delivery.png",

                        ),
                    ),
                  ), 
              ), 
            ],
          ),
        ),
          Padding(
            padding: const EdgeInsets.only(left: 26, top: 100, right: 26),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 50,
                  width: 50,
                  child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Order(),
                            )
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0XFFEDEDED),
                        //fixedSize: Size(44, 44),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      child: Icon(
                        Icons.keyboard_arrow_left,
                        color: Color(0XFF2A2A2A),
                        size: 30,
                      )
                  ),
                ),
                SizedBox(
                  height: 50,
                  width: 50,
                  child: ElevatedButton(
                      onPressed: () {

                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0XFFEDEDED),
                        //fixedSize: Size(44, 44),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      child: SvgPicture.asset(
                        "assets/icons/delivery/Gps.svg",
                        color: Color(0XFF2A2A2A),
                        height: 26,
                        width: 26,
                      )
                  ),
                )
              ],
            ),
          )
      ],
      ),
    );
  }
}
