// ignore_for_file: sized_box_for_whitespace

import 'package:ansahni/widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:ansahni/widgets/review_post.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';


class FacilityScreen extends StatefulWidget {
  const FacilityScreen({super.key});

  @override
  State<FacilityScreen> createState() => _FacilityScreenState();
}

class _FacilityScreenState extends State<FacilityScreen> {
  final List<int> percentages = [5, 10, 20, 30, 35];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F6F6),
      appBar: AppBar(
        title: Text(
          "Facility",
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
                  margin: EdgeInsets.only(top: 10, bottom: 20),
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

              // Facility Name & Info
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                child: Text(
                  "Bella Italia Coffee",
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, bottom: 10),
                child: Text(
                  "123 Main Street, Anytown",
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Color(0xFF424242),
                  ),
                ),
              ),

              // Ratings Section
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    // Facility Rating Box
                    Container(
                      width: 120,
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: BoxBorder.all(
                          color: Color(0xFFFFA260),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(0, 2),
                            blurRadius: 4,
                            spreadRadius: 0,
                            color: Color(0x3F000000),
                          ),
                        ],
                        color: Colors.white,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Rating Number
                          Text(
                            "4.7",
                            style: TextStyle(
                              fontFamily: 'Roboto Mono',
                              fontWeight: FontWeight.w700,
                              fontSize: 20,
                            ),
                          ),

                          // const SizedBox(height: 5),

                          // Rating Stars Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // N Filled Stars
                              ...List.generate(4, (index) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 2),
                                  child: Image.asset(
                                    'assets/icons/star_filled.png',
                                    width: 15,
                                    height: 15,
                                  ),
                                );
                              }),

                              // M Outlined Stars
                              ...List.generate(1, (index) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 2),
                                  child: Image.asset(
                                    'assets/icons/star_outlined.png',
                                    width: 15,
                                    height: 15,
                                  ),
                                );
                              }),
                            ],
                          ),
                          Text.rich(
                            TextSpan(
                              children: [
                                const TextSpan(
                                  text: '234',
                                  style: TextStyle(
                                    fontFamily: 'Roboto Mono',
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                    color: Color(0xFF000000),
                                  ),
                                ),
                                const TextSpan(
                                  text: ' Reviews',
                                  style: TextStyle(
                                    fontFamily: 'Roboto Mono',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 13,
                                    color: Color(0xFF424242),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        ],
                      ),
                    ),

                    // Ratings Percent Indicator Section
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ...List.generate(5, (index) {
                            return Container(
                              margin: const EdgeInsets.only(left: 25, top: 1, bottom: 1),
                              child: Row(
                                children: [
                                  // Rating level (1 to 5)
                                  Text(
                                    "${index + 1}",
                                    style: const TextStyle(
                                      fontFamily: 'Roboto Mono',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                      color: Color(0xFF424242),
                                    ),
                                  ),

                                  const SizedBox(width: 8),

                                  // Progress bar
                                  Expanded(
                                    child: LinearPercentIndicator(
                                      lineHeight: 8.0,
                                      percent: percentages[index] / 100,
                                      backgroundColor: Colors.grey.shade300,
                                      progressColor: Color(0xFFFFA260),
                                      barRadius: const Radius.circular(8),
                                      animation: true,
                                      padding: EdgeInsets.zero,
                                    ),
                                  ),

                                  const SizedBox(width: 8),

                                  // Percent Text
                                  Container(
                                    width: 35,
                                    child: Text(
                                      "${percentages[index]} %",
                                      textAlign: TextAlign.right,
                                      style: TextStyle(
                                        fontFamily: 'Roboto Mono',
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                        color: Color(0xFF424242),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Reviews Posts
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                child: Text(
                  "Reviews",
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ),
              ...List.generate(3, (index) => ReviewPost()),
            ],
          ),
        ),
      ),
    );
  }
}
