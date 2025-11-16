// ignore_for_file: sized_box_for_whitespace

import 'package:ansahni/widgets/app_drawer.dart';
import 'package:ansahni/widgets/facility_filter.dart';
import 'package:flutter/material.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final List<String> ratingEmojis = ["👎", "😞", "😐", "😊", "👍"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F6F6),
      appBar: AppBar(
        title: Text(
          "Add a Review",
          style: TextStyle(
            fontFamily: 'Roboto Mono',
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
      ),
      drawer: AppDrawer(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Facility Image Box
              Center(
                child: Container(
                  margin: EdgeInsets.only(top: 10, bottom: 10),
                  height: 210,
                  width: MediaQuery.of(context).size.width - 40,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      height: 210,
                      width: MediaQuery.of(context).size.width - 40,
                      "assets/images/coffee_shop_1.jpg",
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),

              // Facility Information Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                child: Text(
                  "Facility Information",
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ),
              // Facility Name Input Textfield
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      // border: Border.all(color: Colors.grey.shade300),
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, 1),
                          blurRadius: 2,
                          spreadRadius: 0,
                          color: Color(0x3F000000),
                        ),
                      ],
                      color: Color(0xFFFFFFFF),
                    ),
                    child: TextField(
                      style: TextStyle(
                        fontFamily: 'Roboto Mono',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF3C3C3C),
                      ),
                      decoration: InputDecoration(
                        hintText: "Enter the facility name",
                        hintStyle: TextStyle(
                          fontFamily: 'Roboto Mono',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0x7F000000),
                        ),
                        border: InputBorder.none,              // removes the default underline
                        enabledBorder: InputBorder.none,       // removes the underline when not focused
                        focusedBorder: InputBorder.none,       // removes the underline when focused
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                      ),
                    ),

                  ),
                ),
              ),
              FacilityFilter(),

              // Rating Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                child: Text(
                  "Facility Information",
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(5, (index) {
                    final ratingEmoji = ratingEmojis[index];

                    return GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFFFF),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(0, 1),
                              blurRadius: 2,
                              spreadRadius: 0,
                              color: Color(0x3F000000),
                            ),
                          ],
                          border: BoxBorder.all(
                            color: Color(0xFFFFA260),
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            ratingEmoji,
                            style: TextStyle(
                              fontFamily: 'Roboto Mono',
                              fontWeight: FontWeight.w400,
                              fontSize: 28,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              // Opinion Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                child: Text(
                  "Opinion",
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
                  child: Container(
                    height: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      /* border: BoxBorder.all(
                        color: Color(0xFFFFA260),
                        width: 2,
                      ), */
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, 1),
                          blurRadius: 2,
                          spreadRadius: 0,
                          color: Color(0x3F000000),
                        ),
                      ],
                      color: Color(0xFFFFFFFF),
                    ),
                    child: TextField(
                      expands: true,
                      maxLines: null,
                      style: TextStyle(
                        fontFamily: 'Roboto Mono',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF3C3C3C),
                      ),
                      decoration: InputDecoration(
                        hintText: "Enter the facility name",
                        hintStyle: TextStyle(
                          fontFamily: 'Roboto Mono',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0x7F000000),
                        ),
                        border: InputBorder.none,              // removes the default underline
                        enabledBorder: InputBorder.none,       // removes the underline when not focused
                        focusedBorder: InputBorder.none,       // removes the underline when focused
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                    ),

                  ),
                ),
              ),

              // Post Button
              Center(
                child: Container(
                  margin: EdgeInsets.only(top: 25),
                  width: 125,
                  height: 55,
                  decoration: BoxDecoration(
                    /* gradient: LinearGradient(
                      colors: [
                        Color(0xFFFDC39C),
                        Color(0xFFE4E4E4),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ), */
                    color: Color(0xFFFFA260),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 2),
                        blurRadius: 4,
                        spreadRadius: 0,
                        color: Color(0x7F000000),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      "Post",
                      style: TextStyle(
                        fontFamily: 'Roboto Mono',
                        fontWeight: FontWeight.w500,
                        fontSize: 20,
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
