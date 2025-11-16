import 'package:flutter/material.dart';
import 'package:ansahni/widgets/app_drawer.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      drawer: AppDrawer(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Title
              Center(
                child: Text(
                  "Ansahni",
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w600,
                    fontSize: 40,
                    color: Color(0xFFFFA260),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Subtitle
              Center(
                child: Text(
                  "Ready for the journey ? Let’s go !",
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Color(0xFF000000),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Full Name Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                child: Text(
                  "Full Name",
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Color(0xFFFFA260),
                        width: 2,
                        style: BorderStyle.solid,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, 1),
                          blurRadius: 8,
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

              // Username Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                child: Text(
                  "Username",
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Color(0xFFFFA260),
                        width: 2,
                        style: BorderStyle.solid,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, 1),
                          blurRadius: 8,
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

              // Email Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                child: Text(
                  "Email",
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Color(0xFFFFA260),
                        width: 2,
                        style: BorderStyle.solid,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, 1),
                          blurRadius: 8,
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

              // Password Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                child: Text(
                  "Password",
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Color(0xFFFFA260),
                        width: 2,
                        style: BorderStyle.solid,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, 1),
                          blurRadius: 8,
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

              // Register Button
              Center(
                child: Container(
                  margin: EdgeInsets.only(top: 25),
                  width: 125,
                  height: 55,
                  decoration: BoxDecoration(
                    color: Color(0xFFFFA260),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 1),
                        blurRadius: 8,
                        spreadRadius: 0,
                        color: Color(0x3F000000),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      "Register",
                      style: TextStyle(
                        fontFamily: 'Roboto Mono',
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
              // Sections Divider Line
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  children: [
                    Expanded(
                      child: Divider(
                        height: 1,
                        color: Color(0xFFFFA260),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        "Or continue with",
                        style: TextStyle(
                          fontFamily: 'Roboto Mono',
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Color(0xFF000000).withAlpha((255 * 0.8).toInt()),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        height: 1,
                        color: Color(0xFFFFA260),
                      ),
                    ),
                  ],
                ),
              ),

              // Google Button
              Center(
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: 25),
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFFFF),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 1),
                        blurRadius: 8,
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
                    child: Image.asset(
                      "assets/logos/google.png",
                      width: 45,
                      height: 45,
                    ),
                  ),
                ),
              ),

              // Last Phrase
              Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Already a member ?',
                        style: TextStyle(
                          fontFamily: 'Roboto Mono',
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                          color: Color(0xFF000000).withAlpha((255 * 0.8).toInt()),
                        ),
                      ),
                      TextSpan(
                        text: ' Sign in now',
                        style: TextStyle(
                          fontFamily: 'Roboto Mono',
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: Color(0xFFFFA260),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
