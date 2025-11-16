import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/facility_filter_provider.dart';

class FacilityFilter extends StatelessWidget {
  const FacilityFilter({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FacilityFilterProvider>();
    final selected = provider.selectedFacility;
    final facilities = provider.facilities;

    final Map<String, String> facilityIcons = {
      'Restaurants': 'assets/icons/restaurant.png',
      'Cafes': 'assets/icons/cafe.png',
      'Gas Stations': 'assets/icons/gas_station.png',
      'Hotels': 'assets/icons/hotel.png',
    };

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          // border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 1),
              blurRadius: 2,
              spreadRadius: 0,
              color: Color(0x3F000000),
            ),
          ],
          color: Color(0xFFFFFFFF),
        ),
        child: DropdownButton<String>(
          value: selected,
          onChanged: (String? newValue) {
            if (newValue != null) {
              provider.setFacility(newValue);
            }
          },
          items: facilities.map<DropdownMenuItem<String>>((String value) {
            final iconPath = facilityIcons[value];
            return DropdownMenuItem<String>(
              value: value,
              child: Row(
                children: [
                  if (iconPath != null)
                    Container(
                      height: 35,
                      width: 35,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFFA260)
                      ),
                      child: Center(
                        child: Image.asset(
                          iconPath,
                          width: 25,
                          height: 25,
                          fit: BoxFit.fitHeight,
                        ),
                      ),
                    )
                  else
                    const Icon(Icons.place, color: Colors.grey),
                  const SizedBox(width: 10),
                  Text(
                    value,
                    style: TextStyle(
                      fontFamily: 'Roboto Mono',
                      fontWeight: value == selected ? FontWeight.w500 : FontWeight.w300,
                      fontSize: 13,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          underline: const SizedBox(),
          isExpanded: true,
          icon: const Icon(Icons.arrow_drop_down),
          iconSize: 24,
        ),
      ),
    );
  }
}
