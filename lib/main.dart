import 'package:ansahni/providers/facility_filter_provider.dart';
import 'package:ansahni/providers/posts_filter_provider.dart';
import 'package:ansahni/screens/facility.dart';
import 'package:ansahni/screens/profile.dart';
import 'package:ansahni/screens/review.dart';
import 'package:ansahni/screens/suggestions.dart';
import 'package:flutter/material.dart';
import 'package:ansahni/screens/feed.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PostsFilterProvider()),
        ChangeNotifierProvider(create: (_) => FacilityFilterProvider()),
      ],
      child: const MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ansahni',
      debugShowCheckedModeBanner: false,
      // debugShowMaterialGrid: true,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: FeedScreen(),
    );
  }
}
