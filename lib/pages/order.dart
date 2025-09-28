import 'package:coffee_shop/pages/caffe_mocha.dart';
import 'package:coffee_shop/pages/delivery.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class Order extends StatefulWidget {
  const Order({super.key});

  @override
  State<Order> createState() => _OrderState();
}

class _OrderState extends State<Order> {
  bool isVisible = true;
  String selectedOption = "Deliver";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withOpacity(0.98),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 26, top: 100, right: 26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 15),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CaffeMocha(),
                                ),
                              );
                            },
                            child: Icon(
                              Icons.keyboard_arrow_left,
                              color: Color(0XFF2A2A2A),
                              size: 35,
                            ),
                          ),
                        ],
                      ),
                      Center(
                        child: Text(
                          "Order",
                          style: GoogleFonts.sora(
                            textStyle: TextStyle(
                              color: Color(0XFF2A2A2A),
                              fontSize: 19,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 35),
                Container(
                  height: 51,
                  width: MediaQuery.of(context).size.width / 1.13,
                  decoration: BoxDecoration(
                    color: Color(0XFFEDEDED),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedOption = "Deliver";
                          });
                        },
                        child: Padding(
                          padding: EdgeInsets.only(left: 5.0),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              height: 41,
                              width: MediaQuery.of(context).size.width / 2.35,
                              decoration: BoxDecoration(
                                color: selectedOption == "Deliver"
                                    ? Color(0XFFC67C4E)
                                    : Color(0XFFEDEDED),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Text(
                                  "Deliver",
                                  style: GoogleFonts.sora(
                                    textStyle: TextStyle(
                                      color: selectedOption == "Deliver"
                                          ? Color(0XFFFFFFFF)
                                          : Color(0XFF242424),
                                      fontSize: 17,
                                      fontWeight: selectedOption == "Deliver"
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedOption = "Pick Up";
                          });
                        },
                        child: Padding(
                          padding: EdgeInsets.only(right: 5.0),
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Container(
                              height: 41,
                              width: MediaQuery.of(context).size.width / 2.35,
                              decoration: BoxDecoration(
                                color: selectedOption == "Pick Up"
                                    ? Color(0XFFC67C4E)
                                    : Color(0XFFEDEDED),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Text(
                                  "Pick Up",
                                  style: GoogleFonts.sora(
                                    color: selectedOption == "Pick Up"
                                        ? Color(0XFFFFFFFF)
                                        : Color(0XFF242424),
                                    fontSize: 17,
                                    fontWeight: selectedOption == "Pick Up"
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 28),
                Text(
                  "Delivery Address",
                  style: GoogleFonts.sora(
                    textStyle: TextStyle(
                      color: Color(0XFF242424),
                      fontSize: 19,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 23),
                Text(
                  "Jl. Kpg Sutoyo",
                  style: GoogleFonts.sora(
                    textStyle: TextStyle(
                      color: Color(0XFF313131),
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Kpg. Sutoyo No. 620, Bilzen, Tanjungbalai.",
                  style: GoogleFonts.sora(
                    textStyle: TextStyle(
                      color: Color(0XFFA2A2A2),
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                SizedBox(height: 24),
                Row(
                  children: [
                    Container(
                      height: 31,
                      width: 155,
                      decoration: BoxDecoration(
                        color: Color(0XFFFFFFFF),
                        borderRadius: BorderRadius.circular(19),
                        border: Border.all(color: Color(0XFFA2A2A2)),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top: 2),
                              child: SvgPicture.asset(
                                "assets/icons/order/Edit.svg",
                                height: 16,
                                width: 16,
                              ),
                            ),
                            SizedBox(width: 6),
                            Text(
                              "Edit Address",
                              style: GoogleFonts.sora(
                                color: Color(0XFF313131),
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      height: 31,
                      width: 130,
                      decoration: BoxDecoration(
                        color: Color(0XFFFFFFFF),
                        borderRadius: BorderRadius.circular(19),
                        border: Border.all(color: Color(0XFFA2A2A2)),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              "assets/icons/order/Add.svg",
                              height: 16,
                              width: 16,
                            ),
                            SizedBox(width: 6),
                            Text(
                              "Add Note",
                              style: GoogleFonts.sora(
                                textStyle: TextStyle(
                                  color: Color(0XFF313131),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Divider(
                  thickness: 1,
                  color: Colors.grey.withOpacity(0.3),
                  indent: 22,
                  endIndent: 22,
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset(
                          "assets/images/order/Caffe_Mocha.png",
                          height: MediaQuery.of(context).size.height / 15,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Caffe Mocha",
                              style: GoogleFonts.sora(
                                textStyle: TextStyle(
                                  color: Color(0XFF242424),
                                  fontSize: 19,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              "Deep Foam",
                              style: GoogleFonts.sora(
                                textStyle: TextStyle(
                                  color: Color(0XFFA2A2A2),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SvgPicture.asset(
                          "assets/icons/order/Decrease.svg",
                          height: 28,
                          width: 28,
                        ),
                        SizedBox(width: 26),
                        Text(
                          "1",
                          style: GoogleFonts.sora(
                            textStyle: TextStyle(
                              color: Color(0XFF2A2A2A),
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(width: 26),
                        SvgPicture.asset(
                          "assets/icons/order/Increase.svg",
                          height: 28,
                          width: 28,
                        ),
                      ],
                    ),
                  ],
                ),
            ],
            ),
          ),
          SizedBox(height: 13,),
          Divider(
            color: Color(0XFFF9F2ED),
            thickness: 4,
          ),
          SizedBox(height: 13,),
          Padding(
            padding: EdgeInsets.only(left: 26, right: 26),
            child: Container(
              height: 69,
              width: MediaQuery.of(context).size.width / 1.13,
              decoration: BoxDecoration(
                color: Color(0XFFFFFFFF),
                borderRadius: BorderRadius.circular(19),
                border: Border.all(
                  color: Color(0XFFEDEDED),
                )
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SvgPicture.asset(
                          "assets/icons/order/Discount.svg",
                          height: 21,
                          width: 21,
                        ),
                        SizedBox(width: 17,),
                        Text(
                          "1 Discount is Applies",
                          style: GoogleFonts.sora(
                            color: Color(0XFF313131),
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      ],
                    ),
                    Icon(
                      Icons.keyboard_arrow_right,
                      color: Color(0XFF2A2A2A),
                      size: 30,
                    )
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 20,),
          Padding(
            padding: EdgeInsets.only(left: 26, right: 26),
            child: Text(
              "Payment Summary",
              style: GoogleFonts.sora(
                textStyle: TextStyle(
                  color: Color(0XFF242424),
                  fontSize: 19,
                  fontWeight: FontWeight.w600,
                )
              ),
            ),
          ),
          SizedBox(height: 21,),
          Padding(
            padding: EdgeInsets.only(left: 26, right: 26),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Price",
                  style: GoogleFonts.sora(
                    textStyle: TextStyle(
                      color: Color(0XFF313131),
                      fontSize: 17,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Text(
                  "\$ 4.53",
                  style: GoogleFonts.sora(
                    textStyle: TextStyle(
                      color: Color(0XFF242424),
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    )
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 13,),
          Padding(
            padding: EdgeInsets.only(left: 26, right: 26),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Delivery Fee",
                  style: GoogleFonts.sora(
                    textStyle: TextStyle(
                      color: Color(0XFF313131),
                      fontSize: 17,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Text(
                      "\$ 2.0",
                      style: GoogleFonts.sora(
                        textStyle: TextStyle(
                          color: Color(0XFF2A2A2A),
                          fontSize: 17,
                          fontWeight: FontWeight.w400,
                          decoration: TextDecoration.lineThrough,
                          decorationColor: Color(0XFF2A2A2A),
                          decorationThickness: 1,
                        ),
                      ),
                    ),
                    SizedBox(width: 10,),
                    Text(
                      "\$ 1.0",
                      style: GoogleFonts.sora(
                        textStyle: TextStyle(
                          color: Color(0XFF242424),
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        )
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
          SizedBox(height: 13,),
        ],
      ),
      bottomNavigationBar: AnimatedSlide(
        offset: isVisible ? Offset.zero : Offset(0, 0.6),
        duration: Duration(milliseconds: 300),
        child: Container(
          height: MediaQuery.of(context).size.height / 5,
          decoration: BoxDecoration(
            color: Color(0XFFFFFFFF),
            borderRadius: BorderRadius.only(topLeft: Radius.circular(19), topRight: Radius.circular(19)),
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 26, top: 15, right: 26),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 17),
                          child: SvgPicture.asset(
                            "assets/icons/order/Wallet.svg",
                            height: 23,
                            width: 23,
                          ),
                        ),
                        SizedBox(width: 19,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Cash/Wallet",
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
                              "\$ 5.53",
                              style: GoogleFonts.sora(
                                  textStyle: TextStyle(
                                    color: Color(0XFFC67C4E),
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 15),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isVisible = !isVisible;
                          });
                        },
                        child: Icon(
                          isVisible
                              ? Icons.keyboard_arrow_down
                          : Icons.keyboard_arrow_up,
                          color: Color(0XFF2A2A2A),
                          size: 30,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 13,),
              Padding(
                padding: EdgeInsets.only(left: 26, right: 26),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height / 16,
                  width: double.infinity,
                  child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Delivery(),
                            )
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0XFFC67C4E),
                        //padding: EdgeInsets.symmetric(horizontal: 160, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(19),
                        ),
                      ),
                    child: Text(
                      "Order",
                      style: GoogleFonts.sora(
                        color: Color(0XFFFFFFFF),
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
