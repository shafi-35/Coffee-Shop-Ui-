import 'package:coffee_shop/pages/caffe_mocha.dart';
import 'package:coffee_shop/widgets/grid_items.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/svg.dart';
import '../constant/color.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> items = ["All Coffee", "Machiato", "Latte", "Americano"];

  int selectedIndex = 0;

  List products = [
    {
      "image": "assets/images/home_page/1.png",
      "title": "Caffe Mocha",
      "subtitle": "Deep Foam",
      "price": "\$ 4.53",
    },
    {
      "image": "assets/images/home_page/2.png",
      "title": "Flat White",
      "subtitle": "Espresso",
      "price": "\$ 3.53",
    },
    {
      "image": "assets/images/home_page/3.png",
      "title": "Mocha Fusi",
      "subtitle": "Ice/Hot",
      "price": "\$ 7.53",
    },
    {
      "image": "assets/images/home_page/4.png",
      "title": "Ceffee Panna",
      "subtitle": "Ice/Hot",
      "price": "\$ 5.53",
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white.withOpacity(0.98),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height / 2.9,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0XFF313131), Color(0XFF111111)],
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 28, top: 80),
                  child: Text(
                    "Location",
                    style: GoogleFonts.sora(
                      textStyle: TextStyle(
                        color: lighterColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Padding(
                  padding: EdgeInsets.only(left: 28),
                  child: Row(
                    children: [
                      Text(
                        "Bilzen, Tanjungbalai",
                        style: GoogleFonts.sora(
                          textStyle: TextStyle(
                            color: Color(0XFFD8D8D8),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.keyboard_arrow_down, color: Color(0XFFD8D8D8)),
                    ],
                  ),
                ),
                SizedBox(height: 35),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 28),
                      child: Container(
                        height: MediaQuery.of(context).size.height / 16,
                        width: MediaQuery.of(context).size.width / 1.46,
                        decoration: BoxDecoration(
                          color: Color(0XFF2A2A2A),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            isDense: true,
                            prefixIconConstraints: BoxConstraints(
                              minHeight: 20,
                              minWidth: 20,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.only(top: 20),
                            prefixIcon: Padding(
                              padding: EdgeInsets.only(
                                left: 13,
                                top: 17,
                                right: 9,
                              ),
                              child: SvgPicture.asset(
                                "assets/icons/home_page/Search.svg",
                                height: MediaQuery.of(context).size.height / 46,
                                width: MediaQuery.of(context).size.width / 20,
                              ),
                            ),
                            hintText: "Search coffee",
                            hintStyle: GoogleFonts.sora(
                              color: lighterColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 17),
                    Container(
                      height: MediaQuery.of(context).size.height / 16,
                      width: MediaQuery.of(context).size.width / 6.9,
                      decoration: BoxDecoration(
                        color: buttonNormal,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          "assets/icons/home_page/Group10.svg",
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 32),
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      children: [
                        Image.asset(
                          "assets/images/home_page/Banner1.png",
                          fit: BoxFit.cover,
                          height: MediaQuery.of(context).size.height / 6,
                          width: MediaQuery.of(context).size.width / 1.16,
                        ),
                        Positioned(
                          top: MediaQuery.of(context).size.height / 55,
                          left: MediaQuery.of(context).size.width / 15,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height:
                                    MediaQuery.of(context).size.height / 34.2,
                                width: MediaQuery.of(context).size.width / 6.2,
                                decoration: BoxDecoration(
                                  color: Color(0XFFED5151),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    Center(
                                      child: Text(
                                        "Promo",
                                        style: GoogleFonts.sora(
                                          color: Color(0XFFFFFFFF),
                                          fontSize: 17,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    //SizedBox(height: 10,),
                                  ],
                                ),
                              ),
                              SizedBox(height: 10),
                              Image.asset(
                                "assets/images/home_page/Text.png",
                                // height: MediaQuery.of(context).size.height / 10,
                                // width: MediaQuery.of(context).size.width / 10,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Padding(
                  padding: EdgeInsets.only(left: 32, right: 32),
                  child: SizedBox(
                    height: 38,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: items.length,
                      //padding: EdgeInsets.symmetric(horizontal: 10),
                      itemBuilder: (context, index) {
                        bool isSelected = index == selectedIndex;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                          child: Container(
                            margin: EdgeInsets.only(right: 22),
                            padding: EdgeInsets.symmetric(
                              horizontal: 13,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? buttonNormal
                                  : Color(0XFFEDEDED).withOpacity(0.5),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Text(
                                items[index],
                                style: GoogleFonts.sora(
                                  textStyle: TextStyle(
                                    color: isSelected
                                        ? Color(0XFFFFFFFF)
                                        : Color(0XFF313131),
                                    fontSize: 16,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: GridView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: products.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 23,
                      mainAxisSpacing: 36,
                      childAspectRatio: 3 / 4.6,
                    ),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          if(index == 0){
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => CaffeMocha(),
                                ),
                            );
                          }
                        },
                        child: ProductCard(
                          image: products[index]["image"],
                          title: products[index]["title"],
                          subtitle: products[index]["subtitle"],
                          price: products[index]["price"],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
