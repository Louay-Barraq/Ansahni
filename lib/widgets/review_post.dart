import 'package:flutter/material.dart';

class ReviewPost extends StatelessWidget {
  const ReviewPost({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: EdgeInsets.only(bottom: 12),
        width: MediaQuery.of(context).size.width - 40,
        height: 160,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFB885),
              Color(0xFFE4E4E4),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 4),
              blurRadius: 4,
              spreadRadius: 0,
              color: Color(0x3F000000),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Image + Name + Description
            Container(
              margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                children: [
                  // Image Circular Box
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: BoxBorder.all(
                        color: Color(0xFFFFA260),
                        width: 2,
                      ),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        "assets/images/woman_face_1.jpg",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  // Spacer
                  const SizedBox(width: 15),
                  // Username + Description
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Username
                          Text(
                            "@foulenabenfoulen",
                            style: TextStyle(
                              fontFamily: 'Roboto Mono',
                              fontWeight: FontWeight.w500,
                              fontSize: 17,
                            ),
                          ),

                          // Description
                          Text.rich(
                            TextSpan(
                              text: '    ', // 4-space indent
                              style: const TextStyle(
                                fontFamily: 'Roboto Mono',
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: Color(0xFF3C3C3C),
                              ),
                              children: [
                                const TextSpan(
                                  text: """
    I love the atmosphere and the coffee here. It’s great place to relax and work. Highly recommend it !
    I love the atmosphere and the coffee here. It’s great place to relax and work. Highly recommend it !
    I love the atmosphere and the coffee here. It’s great place to relax and work. Highly recommend it !
                          """,
                                ),
                              ],
                            ),
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                            softWrap: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Rating Box
            Expanded(
              child: Container(
                margin: EdgeInsets.only(bottom: 10),
                width: 160,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(0, 4),
                      blurRadius: 4,
                      spreadRadius: 0,
                      color: Color(0x3F000000),
                    ),
                  ],
                  color: Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Image.asset(
                      height: 25,
                      width: 25,
                      "assets/icons/star.png",
                    ),

                    Text(
                      "3",
                      style: TextStyle(
                        fontFamily: 'Roboto Mono',
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        letterSpacing: 2,
                      ),
                    ),

                    SizedBox(width: 10),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}