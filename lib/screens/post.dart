import 'package:ansahni/widgets/app_drawer.dart';
import 'package:flutter/material.dart';


class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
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
              // User Box
              Center(
                child: Container(
                  margin: EdgeInsets.only(top: 10, bottom: 5),
                  height: 45,
                  width: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 2),
                        blurRadius: 4,
                        spreadRadius: 0,
                        color: Color(0x3F000000),
                      ),
                    ],
                    color: Color(0xFFFFB885),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 15, right: 10),
                        height: 35,
                        width: 35,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            "assets/images/woman_face_1.jpg",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            "@louaybarraq",
                            style: TextStyle(
                              fontFamily: 'Roboto Mono',
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Color(0xFF333333),
                            ),
                          ),
                        ),
                      ),

                      Container(width: 15),
                    ],
                  ),
                ),
              ),

              // Facility Images Section
              Center(
                child: Container(
                  margin: EdgeInsets.only(top: 10, bottom: 15),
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

              // Facility Type & Name Box
              Center(
                child: Container(
                  height: 45,
                  width: MediaQuery.of(context).size.width - 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 2),
                        blurRadius: 4,
                        spreadRadius: 0,
                        color: Color(0x3F000000),
                      ),
                    ],
                    color: Color(0xFFFFB885),
                  ),
                  child: Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 15, right: 10),
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: BoxBorder.all(
                            color: Colors.white60,
                            width: 2,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 17.5,
                          backgroundColor: Colors.transparent,
                          child: Image.asset(
                            "assets/icons/cafe.png",
                            width: 25,
                            height: 25,
                            fit: BoxFit.contain,
                          ),
                        ),

                      ),

                      Expanded(
                        child: Center(
                          child: Text(
                            "Bella Italia Coffee",
                            style: TextStyle(
                              fontFamily: 'Roboto Mono',
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),

                      Container(width: 15),
                    ],
                  ),
                ),
              ),

              // Post Description Text
              Padding(
                padding: const EdgeInsets.fromLTRB(25, 20, 25, 10),
                child: Text(
                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Cras non tellus ullamcorper, fermentum lectus quis, varius libero. Nunc tincidunt aliquet metus et sagittis. Nullam sodales justo ac elit convallis egestas. Proin massa tortor, consectetur a nunc non, scelerisque molestie justo. In at mi sed tortor varius volutpat eget et lectus. Vestibulum sollicitudin, dui eu rutrum feugiat, magna enim ultrices tellus, ut aliquam risus lacus ornare diam. Aenean ullamcorper varius augue, blandit lobortis neque pretium at. Aliquam felis eros, bibendum id pulvinar ut, elementum in risus. Nam pharetra faucibus magna, eget tempus purus varius ac. Praesent egestas tellus in lorem sodales, sed pulvinar arcu auctor. Ut malesuada blandit dignissim. Vivamus ac eleifend ex, nec ullamcorper arcu.",
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Color(0xFF424242),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(25, 20, 25, 10),
                child: Text(
                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Cras non tellus ullamcorper, fermentum lectus quis, varius libero. Nunc tincidunt aliquet metus et sagittis. Nullam sodales justo ac elit convallis egestas. Proin massa tortor, consectetur a nunc non, scelerisque molestie justo. In at mi sed tortor varius volutpat eget et lectus. Vestibulum sollicitudin, dui eu rutrum feugiat, magna enim ultrices tellus, ut aliquam risus lacus ornare diam. Aenean ullamcorper varius augue, blandit lobortis neque pretium at. Aliquam felis eros, bibendum id pulvinar ut, elementum in risus. Nam pharetra faucibus magna, eget tempus purus varius ac. Praesent egestas tellus in lorem sodales, sed pulvinar arcu auctor. Ut malesuada blandit dignissim. Vivamus ac eleifend ex, nec ullamcorper arcu.",
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Color(0xFF424242),
                  ),
                ),
              ),

              SizedBox(height: 12),

              // Like Button Box
              Center(
                child: Container(
                  width: 125,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Color(0xFFFFFFFF),
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 1),
                        blurRadius: 2,
                        spreadRadius: 0,
                        color: Color(0x3F000000),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        width: 30,
                        height: 30,
                        "assets/icons/heart.png",
                      ),

                      SizedBox(width: 12),

                      Text(
                        "23",
                        style: TextStyle(
                          fontFamily: 'Roboto Mono',
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      )
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
