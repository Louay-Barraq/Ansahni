import 'package:flutter/material.dart';

enum PostCategory { friends, nearby, trending }

class PostsFilterProvider extends ChangeNotifier {
  PostCategory _selectedCategory = PostCategory.friends;

  PostCategory get selectedCategory => _selectedCategory;

  void setCategory(PostCategory category) {
    if (_selectedCategory != category) {
      _selectedCategory = category;
      notifyListeners();
      print("Selected Category : $_selectedCategory");
    }
  }
}
