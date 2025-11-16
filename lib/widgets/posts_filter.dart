import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/posts_filter_provider.dart';

class PostsFilter extends StatelessWidget {
  const PostsFilter({super.key});

  @override
  Widget build(BuildContext context) {
    final selected = context.watch<PostsFilterProvider>().selectedCategory;

    final List<Map<String, dynamic>> filters = [
      {'label': 'Friends', 'category': PostCategory.friends},
      {'label': 'Nearby', 'category': PostCategory.nearby},
      {'label': 'Trending', 'category': PostCategory.trending},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(filters.length, (index) {
          final label = filters[index]['label'];
          final category = filters[index]['category'] as PostCategory;
          final isSelected = selected == category;

          return GestureDetector(
            onTap: () {
              context.read<PostsFilterProvider>().setCategory(category);
            },
            child: Container(
              width: 115,
              height: 35,
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFFFA260) : const Color(0xFFFFFFFF),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, 1),
                    blurRadius: 2,
                    spreadRadius: 0,
                    color: Color(0x3F000000),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  label,
                  style: TextStyle(
                    fontFamily: 'Roboto Mono',
                    fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
