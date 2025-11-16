import 'package:flutter/material.dart';

class FacilityFilterProvider extends ChangeNotifier {
  String _selectedFacility = 'Restaurants';
  final List<String> _facilities = ['Restaurants', 'Cafes', 'Gas Stations', 'Hotels'];

  String get selectedFacility => _selectedFacility;
  List<String> get facilities => _facilities;

  void setFacility(String newFacility) {
    if (_selectedFacility != newFacility) {
      _selectedFacility = newFacility;
      notifyListeners();
      print("Selected Facility : $_selectedFacility");
    }
  }
}
