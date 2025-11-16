import 'package:flutter/material.dart';

class FeedPost extends StatelessWidget {
  const FeedPost({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10),
        width: MediaQuery.of(context).size.width - 40,
        height: 375,
        decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [
                Color(0xFFFFB885),
                Color(0xFFE4E4E4),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 2),
              blurRadius: 4,
              spreadRadius: 0,
              color: Color(0x3F000000),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 25),
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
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
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  SizedBox(width: 20),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "@louaybarraq",
                        style: TextStyle(
                          fontFamily: 'Roboto Mono',
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                          color: Color(0xFF333333),
                        ),
                      ),

                      Text(
                        "Bella Italia Coffee",
                        style: TextStyle(
                          fontFamily: 'Roboto Mono',
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),

            Container(
              margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              height: 200,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  "assets/images/coffee_shop_1.jpg",
                  fit: BoxFit.fitWidth,
                ),
              ),
            ),

            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 5),
              child: Text(
                "I love the atmosphere and the coffee here. It’s great place to relax and work. Highly recommend it !",
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                softWrap: true,
                style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: Color(0xFF3C3C3C)
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 50),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Like Row
                  Row(
                    children: [
                      Image.asset(
                        width: 20,
                        height: 20,
                        "assets/icons/heart.png",
                      ),

                      SizedBox(width: 7),

                      Text(
                        "23",
                        style: TextStyle(
                          fontFamily: 'Roboto Mono',
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                        ),
                      )
                    ],
                  ),

                  // Comment Row
                  Row(
                    children: [
                      Image.asset(
                        width: 20,
                        height: 20,
                        "assets/icons/comment.png",
                      ),

                      SizedBox(width: 7),

                      Text(
                        "5",
                        style: TextStyle(
                          fontFamily: 'Roboto Mono',
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                        ),
                      )
                    ],
                  ),

                  // Share Row
                  Row(
                    children: [
                      Image.asset(
                        width: 20,
                        height: 20,
                        "assets/icons/share.png",
                      ),

                      SizedBox(width: 7),

                      Text(
                        "2",
                        style: TextStyle(
                          fontFamily: 'Roboto Mono',
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                        ),
                      )
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
