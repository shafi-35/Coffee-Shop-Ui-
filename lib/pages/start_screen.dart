import 'package:coffee_shop/constant/image_string.dart';
import 'package:coffee_shop/constant/text_string.dart';
import 'package:coffee_shop/widgets/bottom_bar_widget.dart';
import 'package:coffee_shop/widgets/button_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constant/color.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color(0XFF050505),
      body: Stack(
        children: [
          SizedBox(height: height, width: width),
          SizedBox(
            width: width,
            child: Image.asset(startPageImage, fit: BoxFit.cover),
          ),
          Positioned(
            bottom: height * 0.09,
            child: SizedBox(
              width: width,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      startPageTitle,
                      style: GoogleFonts.sora(
                        textStyle: TextStyle(
                          fontSize: 35,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 13),
                    Text(
                      startPageSubTitle,
                      style: GoogleFonts.sora(
                        textStyle: TextStyle(
                          color: lighterColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 45),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: ((context) => BottomBarWidget()),
                          ),
                        );
                      },
                      child: ButtonWidget(title: getStarted),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
