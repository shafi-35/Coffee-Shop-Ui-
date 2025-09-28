import 'package:coffee_shop/pages/home_screen.dart';
import 'package:coffee_shop/pages/order.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class CaffeMocha extends StatefulWidget {
  const CaffeMocha({super.key});

  @override
  State<CaffeMocha> createState() => _CaffeMochaState();
}

class _CaffeMochaState extends State<CaffeMocha> {
  String selectedSize = "M"; 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withOpacity(0.98),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 26, top: 100, right: 26),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 15.0, right: 17.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
        },
                      child: Icon(
                        Icons.keyboard_arrow_left,
                        color: Color(0XFF2A2A2A),
                        size: 35,
                      ),
                    ),
                    Text(
                      "Detail", 
                      style: GoogleFonts.sora(
                        textStyle: TextStyle(
                          color: Color(0XFF242424),
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                        )
                      ),
                    ),
                    SvgPicture.asset(
                      "assets/icons/caffe_mocha/Heart.svg",
                    ),
                  ],
                ),
              ),
              SizedBox(height: 35,),
              Image.asset(
                "assets/images/caffe_mocha/Caffe_Mocha.png",
                fit: BoxFit.cover,
                width: MediaQuery.of(context).size.width / 1.13,
              ),
              SizedBox(height: 20,),
              Text(
                "Caffe Mocha", 
                style: GoogleFonts.sora(
                  textStyle: TextStyle(
                    color: Color(0XFF242424),
                    fontSize: 23,
                    fontWeight: FontWeight.w600,
                  )
                ),
              ),
              //SizedBox(height: 1,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Ice/Hot",
                    style: GoogleFonts.sora(
                      textStyle: TextStyle(
                        color: Color(0XFFA2A2A2),
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        height: 44,
                        width: 44,
                        decoration: BoxDecoration(
                          color: Color(0XFFEDEDED).withOpacity(0.6),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Image.asset(
                          "assets/images/caffe_mocha/Delivery.png",
                        ),
                      ),
                      SizedBox(width: 13,),
                      Container(
                        height: 44,
                        width: 44,
                        decoration: BoxDecoration(
                          color: Color(0XFFEDEDED).withOpacity(0.6),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Image.asset(
                          "assets/images/caffe_mocha/Quality.png",
                        ),
                      ),
                      SizedBox(width: 13,),
                      Container(
                        height: 44,
                        width: 44,
                        decoration: BoxDecoration(
                          color: Color(0XFFEDEDED).withOpacity(0.6),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Image.asset(
                          "assets/images/caffe_mocha/Milk.png",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 10,),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.star,
                    color: Color(0XFFFBBE21),
                    size: 28,
                  ),
                  SizedBox(width: 4,),
                  Text(
                      "4.8",
                      style: GoogleFonts.sora(
                        textStyle: TextStyle(
                          color: Color(0XFF2A2A2A),
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ),
                  SizedBox(width: 3,),
                  Padding(
                    padding: EdgeInsets.only(top: 0.8),
                    child: Text(
                      "(230)",
                      style: GoogleFonts.sora(
                        textStyle: TextStyle(
                          color: Color(0XFFA2A2A2),
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        )
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(height: 15,),
              Divider(
                color: Colors.grey.withOpacity(0.3),
                thickness: 1,
                indent: 22,
                endIndent: 22,
              ), 
              SizedBox(height: 15,), 
              Text(
                "Description", 
                style: GoogleFonts.sora(
                  textStyle: TextStyle(
                    color: Color(0XFF242424),
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 13,),
              Text.rich(
                TextSpan(
                  text: "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk the fo.. ",
                    style: GoogleFonts.sora(
                      textStyle: TextStyle(
                        color: Color(0XFFA2A2A2),
                        fontSize: 17,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  children: [
                    TextSpan(
                      text: "Read More",
                      style: GoogleFonts.sora(
                        textStyle: TextStyle(
                          color: Color(0XFFC67C4E),
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        )
                      )
                    ),
                  ],
                )
              ),
              SizedBox(height: 15,),
              Text(
                "Size",
                style: GoogleFonts.sora(
                  textStyle: TextStyle(
                    color: Color(0XFF242424),
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: 16,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 49,
                    width: MediaQuery.of(context).size.width / 3.8,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: Colors.grey.withOpacity(0.3),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "S",
                        style: GoogleFonts.sora(
                          color: Color(0XFF242424),
                          fontSize: 19,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
        
                  SizedBox(width: 10,),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedSize = "M"; 
                      });
                    },
                    child: Container(
                      height: 49,
                      width: MediaQuery.of(context).size.width / 3.8,
                      decoration: BoxDecoration(
                        color: selectedSize == "M"
                            ? Color(0XFFC67C4E).withOpacity(0.1)
                        : Colors.white,
                        borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: selectedSize == "M"
                                ? Color(0XFFC67C4E)
                                : Colors.grey.withOpacity(0.3),
                          ),
                      ),
                      child: Center(
                        child: Text(
                          "M",
                          style: GoogleFonts.sora(
                            color: selectedSize == "M" 
                            ? Color(0XFFC67C4E)
                            : Color(0XFF242424),
                            fontSize: 19,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10,),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedSize = "L";
                      });
                    },
                    child: Container(
                      height: 49,
                      width: MediaQuery.of(context).size.width / 3.8,
                      decoration: BoxDecoration(
                        color: selectedSize == "L"
                            ? Color(0XFFC67C4E).withOpacity(0.1)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: selectedSize == "L"
                                ? Color(0XFFC67C4E)
                                : Colors.grey.withOpacity(0.3),
                          ),
                      ),
                      child: Center(
                        child: Text(
                          "L",
                          style: GoogleFonts.sora(
                            color: selectedSize == "L"
                                ? Color(0XFFC67C4E)
                                : Color(0XFF242424),
                            fontSize: 19,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: MediaQuery.of(context).size.height / 7,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadiusDirectional.only(topStart: Radius.circular(19), topEnd: Radius.circular(19)),
        ),
        child: Padding(
          padding: EdgeInsets.only(left: 26, right: 26, bottom: 35),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 21),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Price",
                      style: GoogleFonts.sora(
                        textStyle: TextStyle(
                          color: Color(0XFF909090),
                          fontSize: 17,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    SizedBox(height: 6,),
                    Text(
                      "\$ 4.53",
                      style: GoogleFonts.sora(
                        textStyle: TextStyle(
                          color: Color(0XFFC67C4E),
                          fontSize: 21,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height / 16,
                width: MediaQuery.of(context).size.width / 1.76,
                child: ElevatedButton(onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => Order(),
                      ),
                  );
                },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0XFFC67C4E),
                      //padding: EdgeInsets.symmetric(horizontal: 85, vertical: 19),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(19),
                      ),
                    ),
                    child: Text(
                      "Buy Now",
                      style: GoogleFonts.sora(
                        textStyle: TextStyle(
                          color: Color(0XFFFFFFFF),
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                        )
                      ),
                    )
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
