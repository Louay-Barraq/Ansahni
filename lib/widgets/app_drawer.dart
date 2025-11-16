import 'package:ansahni/screens/auth/login.dart';
import 'package:ansahni/screens/auth/register.dart';
import 'package:ansahni/screens/post.dart';
import 'package:flutter/material.dart';
import 'package:ansahni/screens/facility.dart';
import 'package:ansahni/screens/feed.dart';
import 'package:ansahni/screens/people.dart';
import 'package:ansahni/screens/profile.dart';
import 'package:ansahni/screens/review.dart';
import 'package:ansahni/screens/suggestions.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(
          right: Radius.circular(16),
        ),
      ),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Color(0xFFFFA260),
            ),
            child: Center(
              child: Text(
                'Ansahni',
                style: TextStyle(
                  fontFamily: 'Roboto Mono',
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          _buildDrawerItem(
            context,
            icon: Icons.feed_outlined,
            label: "Feed",
            destination: FeedScreen(),
          ),
          _buildDrawerItem(context,
            icon: Icons.location_on_outlined,
            label: "Facilities",
            destination: FacilityScreen(),
          ),
          _buildDrawerItem(context,
            icon: Icons.people_outline,
            label: "People",
            destination: PeopleScreen(),
          ),
          _buildDrawerItem(context,
            icon: Icons.person_outline,
            label: "Profile",
            destination: ProfileScreen(),
          ),
          _buildDrawerItem(context,
            icon: Icons.rate_review_outlined,
            label: "Reviews",
            destination: ReviewScreen(),
          ),
          _buildDrawerItem(context,
            icon: Icons.lightbulb_outline,
            label: "Suggestions",
            destination: SuggestionsScreen(),
          ),
          _buildDrawerItem(context,
            icon: Icons.post_add,
            label: "Post",
            destination: PostScreen(),
          ),
          _buildDrawerItem(context,
            icon: Icons.login,
            label: "Login",
            destination: LoginScreen(),
          ),
          _buildDrawerItem(context,
            icon: Icons.app_registration,
            label: "Register",
            destination: RegisterScreen(),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
      BuildContext context, {
        required IconData icon,
        required String label,
        required Widget destination,
      }) {
    return ListTile(
      leading: Icon(icon, color: Color(0xFFFFA260)),
      title: Text(
        label,
        style: TextStyle(
          fontFamily: 'Roboto Mono',
          fontWeight: FontWeight.w500,
          fontSize: 16,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => destination),
        );
      },
    );
  }
}
