// ignore_for_file: sized_box_for_whitespace

import 'package:flutter/material.dart';

class SuggestionsCard extends StatelessWidget {
  const SuggestionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width - 30,
        height: 170,
        child: Stack(
          children: [
            // Background Gradient Box
            Positioned(
              top: 25,
              right: 5,
              child: Container(
                width: MediaQuery.of(context).size.width - 60,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFFFFB885),
                      Color(0xFFE4E4E4),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(0, 4),
                      blurRadius: 4,
                      spreadRadius: 0,
                      color: Color(0x3F000000),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 10),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            height: 75,
                            "assets/images/coffee_shop_1.jpg",
                          ),
                        ),
                      ),

                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text("Bella Italia Coffee",
                            style: TextStyle(
                              fontFamily: 'Roboto Mono',
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                      offset: Offset(0, 4),
                                      blurRadius: 4,
                                      spreadRadius: 0,
                                      color: Color(0x3F000000)
                                  )
                                ]

                            ),
                            padding: EdgeInsets.symmetric(horizontal: 35, vertical: 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.asset(
                                  height: 25,
                                  width: 25,
                                  "assets/icons/star.png",
                                ),

                                SizedBox(width: 25),
                                Text(
                                  "4.7",
                                  style: TextStyle(
                                    fontFamily: 'Roboto Mono',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16,
                                    letterSpacing: 2,
                                  ),
                                ),

                              ],
                            ),
                          )
                        ],
                      )

                    ],
                  ),
                ),
              ),
            ),

            // Circular Badge With Number
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Color(0xFFEDEDED),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(0, 4),
                      blurRadius: 4,
                      spreadRadius: 0,
                      color: Color(0x3F000000),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    "1",
                    style: TextStyle(
                      fontFamily: 'Roboto Mono',
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
