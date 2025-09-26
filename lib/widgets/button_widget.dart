import 'package:coffee_shop/constant/color.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class ButtonWidget extends StatelessWidget {
  final String title;
  const ButtonWidget({super.key,
  required this.title
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: 380,
      decoration: BoxDecoration(
        color: buttonNormal,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Text(
          title,
          style: GoogleFonts.sora(
            textStyle: TextStyle(
              color: whiteColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            )
          ),
        ),
      ),
    );
  }
}
